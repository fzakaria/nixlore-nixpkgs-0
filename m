From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] figma-linux: package from source, remove with lib
Date: Mon, 21 Jul 2025 03:27:41 +0000
Message-ID: <426795.rc2218119886@nixpkgs.nixlore.dev>
In-Reply-To: <426795.patch.e8cc12ea1ad6@nixpkgs.nixlore.dev>
References: <426795@nixpkgs.nixlore.dev> <426795.patch.e8cc12ea1ad6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426795#discussion_r2218119886
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/figma-linux/package.nix b/pkgs/by-name/fi/figma-linux/package.nix
> @@ -1,96 +1,90 @@
> [...]
> +  p7zip,
> +  # there's a setting "use zenity for dialogs"
> +  zenity,
> +
> +  copyDesktopItems,
> +  makeBinaryWrapper,
> +  makeDesktopItem,
>    ...

```suggestion
```
