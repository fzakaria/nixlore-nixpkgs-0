From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blint: 3.0.5 -> 4.0.1; python3Packages.{multi-demangle, wasm-tools}: init
Date: Tue, 10 Nov 2026 21:32:45 +0000
Message-ID: <584909.rc4530798548@nixpkgs.nixlore.dev>
In-Reply-To: <584909.rc4506443543@nixpkgs.nixlore.dev>
References: <584909@nixpkgs.nixlore.dev> <584909.rc4506443543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584909#discussion_r4530798548
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wasm-tools/default.nix b/pkgs/development/python-modules/wasm-tools/default.nix

Thanks. The coverage tests for this package are quite quick and there are no unrecognized args, so I guess it would be okay to keep using the real one. This said, I don't know how actually useful the coverage is here, so I don't mind using the stubs either.
