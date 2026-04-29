From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] various: Fix dead changelog urls
Date: Wed, 29 Apr 2026 05:39:49 +0000
Message-ID: <514344.rc3158832434@nixpkgs.nixlore.dev>
In-Reply-To: <514344.rc3156889415@nixpkgs.nixlore.dev>
References: <514344@nixpkgs.nixlore.dev> <514344.rc3156889415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514344#discussion_r3158832434
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-gone/package.nix b/pkgs/by-name/gi/git-gone/package.nix
> @@ -19,8 +19,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>    meta = {
>      description = "Cleanup stale Git branches of merge requests";
> -    homepage = "https://github.com/swsnr/git-gone";
> -    changelog = "https://github.com/swsnr/git-gone/raw/v${finalAttrs.version}/CHANGELOG.md";
> +    homepage = "https://codeberg.org/swsnr/git-gone";
> +    changelog = "https://codeberg.org/swsnr/git-gone/raw/v${finalAttrs.version}/CHANGELOG.md";

You're right, upstream deleted the changelog in https://codeberg.org/swsnr/git-gone/commit/ad25bf8ab863f8a0ce7b07c1796d2cc9db1a1ecd
