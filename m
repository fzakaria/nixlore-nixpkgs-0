From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blint: 3.0.5 -> 4.0.1; python3Packages.{multi-demangle, wasm-tools}: init
Date: Mon, 09 Nov 2026 06:59:03 +0000
Message-ID: <584909.rc4510154623@nixpkgs.nixlore.dev>
In-Reply-To: <584909.rc4506443543@nixpkgs.nixlore.dev>
References: <584909@nixpkgs.nixlore.dev> <584909.rc4506443543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584909#discussion_r4510154623
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wasm-tools/default.nix b/pkgs/development/python-modules/wasm-tools/default.nix

Is there a reason why we should add this? the [docs](https://github.com/NixOS/nixpkgs/blob/9d231729ef9bb36a680ffa9004785cf426950de5/doc/languages-frameworks/python.section.md?plain=1#L1350) only mention:

> If pytest fails with `unrecognized arguments: --cov`, add `pytest-cov-stub` to `nativeCheckInputs`
rather than `pytest-cov`.

But this doesn't seem to be the case, here.
