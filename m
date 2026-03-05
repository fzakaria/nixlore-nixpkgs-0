From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stirling-pdf: 2.4.5 -> 2.6.0; nixos/stirling-pdf: add timhae as maintainer
Date: Thu, 05 Mar 2026 16:16:14 +0000
Message-ID: <496929.rc2891016485@nixpkgs.nixlore.dev>
In-Reply-To: <496929.patch.c26a892ada69@nixpkgs.nixlore.dev>
References: <496929@nixpkgs.nixlore.dev> <496929.patch.c26a892ada69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496929#discussion_r2891016485
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stirling-pdf/package.nix b/pkgs/by-name/st/stirling-pdf/package.nix
> @@ -15,7 +15,7 @@
>    wrapGAppsHook3,
>  
>    glib-networking,
> -  jre,
> +  openjdk25,

I'd just use `jdk25` if possible.

Also, instead of changing the usage of `jre` throughout the file, you could just put `jre = jdk25;` into the `let in` block, above `gradle = gradle_8;`
