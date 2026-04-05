From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: fix aarch64-linux build failure
Date: Sun, 05 Apr 2026 14:57:44 +0000
Message-ID: <506893.rc3036959225@nixpkgs.nixlore.dev>
In-Reply-To: <506893.rc3036616177@nixpkgs.nixlore.dev>
References: <506893@nixpkgs.nixlore.dev> <506893.rc3036616177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506893#discussion_r3036959225
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deno/package.nix b/pkgs/by-name/de/deno/package.nix
> @@ -46,6 +47,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      ./patches/0002-tests-replace-hardcoded-paths.patch
>      ./patches/0003-tests-linux-no-chown.patch
>      ./patches/0004-tests-darwin-fixes.patch
> +    (fetchpatch {
> +      url = "https://patch-diff.githubusercontent.com/raw/denoland/deno/pull/33179.patch";

Thank you, fixed
