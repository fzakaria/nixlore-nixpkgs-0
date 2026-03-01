From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chameleonultragui: init at 1.3
Date: Sun, 01 Mar 2026 19:19:08 +0000
Message-ID: <455441.rc2869691744@nixpkgs.nixlore.dev>
In-Reply-To: <455441.patch.033ce4d4815b@nixpkgs.nixlore.dev>
References: <455441@nixpkgs.nixlore.dev> <455441.patch.033ce4d4815b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455441#discussion_r2869691744
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chameleonultragui/package.nix b/pkgs/by-name/ch/chameleonultragui/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  makeWrapper,
> +  pkg-config,
> +  makeDesktopItem,
> +  copyDesktopItems,
> +
> +}:
> +
> +flutter.buildFlutterApplication rec {

https://github.com/NixOS/nixpkgs/blob/c8be52e770e62fd7dbc2e33ab275b7ac9791c340/doc/languages-frameworks/dart.section.md?plain=1#L105
