From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Zl plugins: add version in settings screen
Date: Sun, 14 Dec 2025 18:26:48 +0000
Message-ID: <462066.rc2617384112@nixpkgs.nixlore.dev>
In-Reply-To: <462066.rc2616556386@nixpkgs.nixlore.dev>
References: <462066@nixpkgs.nixlore.dev> <462066.rc2616556386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462066#discussion_r2617384112
X-GitHub-Login: magnetophon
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

OK, done.
