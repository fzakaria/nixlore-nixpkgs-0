From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] luarenamer: init at 5.10.1; shoko: add plugin test
Date: Thu, 15 Jan 2026 11:06:27 +0000
Message-ID: <480095.rc2693951252@nixpkgs.nixlore.dev>
In-Reply-To: <480095.rc2693946182@nixpkgs.nixlore.dev>
References: <480095@nixpkgs.nixlore.dev> <480095.rc2693946182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480095#discussion_r2693951252
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shoko-webui/package.nix b/pkgs/by-name/sh/shoko-webui/package.nix
> @@ -11,13 +11,13 @@
> [...]
> +  version = "2.5.0";
>  
>    src = fetchFromGitHub {
>      owner = "ShokoAnime";
>      repo = "Shoko-WebUI";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-plXTAN3V0tcAe+uMs4XwYHO1UC9DCAxcMPVNKdFobcY=";
> +    hash = "sha256-P1Fs/LAd8740uyUY6Av0Bogm+XKRre+nPc5FusQKD7c=";

Latest is https://github.com/ShokoAnime/Shoko-WebUI/releases/tag/v2.4.1, did they pull 2.5.0 or it never existed and was assumed from `shoko`?
