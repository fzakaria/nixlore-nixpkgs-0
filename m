From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blint: 3.0.5 -> 4.0.1; python3Packages.{multi-demangle, wasm-tools}: init
Date: Sun, 08 Nov 2026 13:49:49 +0000
Message-ID: <584909.rc4506441840@nixpkgs.nixlore.dev>
In-Reply-To: <584909.patch.f6e8a6a83790@nixpkgs.nixlore.dev>
References: <584909@nixpkgs.nixlore.dev> <584909.patch.f6e8a6a83790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584909#discussion_r4506441840
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wasm-tools/default.nix b/pkgs/development/python-modules/wasm-tools/default.nix

could we just use `jq` directly instead? using `pkgs` can mess with the cross compilation splicing. Or if we can move this to the argument of `callPackage` in `python-packages`: `callPackage .... { inherit (pkgs) jq; };`
