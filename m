From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: immich
Date: Sat, 26 Sep 2026 20:18:15 +0000
Message-ID: <566878.c5849546638@nixpkgs.nixlore.dev>
In-Reply-To: <566878@nixpkgs.nixlore.dev>
References: <566878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/566878#issuecomment-5849546638
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The WASM unreproducibility likely comes from wizer: https://github.com/bytecodealliance/wizer/issues/153
Not much we can do other than wait that the feature is implemented or submit a PR there.

This seems to be consistent with my tests that indicate that the output from https://github.com/extism/js-pdk/blob/beacc9ad9e6bac6250143980b669d2e6c68aaa18/crates/cli/src/main.rs#L75-L90 is not reproducible (while `shim.wasm` is)

As for the python `pyc` things, I have opened a PR here: https://github.com/NixOS/nixpkgs/pull/567235
