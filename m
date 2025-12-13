From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Zl plugins: add version in settings screen
Date: Sat, 13 Dec 2025 22:06:03 +0000
Message-ID: <462066.rc2616556386@nixpkgs.nixlore.dev>
In-Reply-To: <462066.patch.1dbbf443db66@nixpkgs.nixlore.dev>
References: <462066@nixpkgs.nixlore.dev> <462066.patch.1dbbf443db66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462066#discussion_r2616556386
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zl/zlsplitter/package.nix b/pkgs/by-name/zl/zlsplitter/package.nix
> @@ -35,8 +36,10 @@ clangStdenv.mkDerivation (finalAttrs: {
>      owner = "ZL-Audio";
>      repo = "ZLSplitter";
>      tag = "${finalAttrs.version}";
> -    hash = "sha256-8a/t1yJG5CUr4udnKIy80exQejDy0HzOi7uMjelPldg=";
> +    hash = "sha256-TILhScqxJsHmXQAyVpKUZpxw93fMsuXeEyR1sHn2X9Y=";
>      fetchSubmodules = true;
> +    # We need the .git to get the commit hash in the settings screen

Same as in https://github.com/NixOS/nixpkgs/pull/461805/files#r2616555763

I would suggest we merge first the other PR and then just copy and paste the methodology from there to here.
