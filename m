From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] newsflash: 4.1.4 -> 4.2.1
Date: Sun, 16 Nov 2025 19:21:53 +0000
Message-ID: <462330.rc2532174969@nixpkgs.nixlore.dev>
In-Reply-To: <462330.patch.4a321d26ad52@nixpkgs.nixlore.dev>
References: <462330@nixpkgs.nixlore.dev> <462330.patch.4a321d26ad52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462330#discussion_r2532174969
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/newsflash/package.nix b/pkgs/by-name/ne/newsflash/package.nix
> @@ -91,17 +90,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      "^v.(\\d+\\.\\d+\\.\\d+)$"
> +    ];
>    };
>  
>    meta = {
>      description = "Modern feed reader designed for the GNOME desktop";
>      homepage = "https://gitlab.com/news-flash/news_flash_gtk";
> +    changelog = "https://gitlab.com/news-flash/news_flash_gtk/-/raw/${finalAttrs.src.tag}/data/io.gitlab.news_flash.NewsFlash.appdata.xml.in.in#:~:text=%3Crelease%20version=%22${finalAttrs.version}%22,%3C/release%3E";

Probably now the longest changelog url in nixpkgs, but it works 😅 (at least in browsers that support [text fragments](https://developer.mozilla.org/en-US/docs/Web/URI/Reference/Fragment/Text_fragments))
