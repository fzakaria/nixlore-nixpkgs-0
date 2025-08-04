From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sideswap: init updateScript, 1.8.0 -> 1.8.2
Date: Mon, 04 Aug 2025 15:45:29 +0000
Message-ID: <430117.rc2251876047@nixpkgs.nixlore.dev>
In-Reply-To: <430117.patch.213dfc8dd8e8@nixpkgs.nixlore.dev>
References: <430117@nixpkgs.nixlore.dev> <430117.patch.213dfc8dd8e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430117#discussion_r2251876047
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sideswap/package.nix b/pkgs/by-name/si/sideswap/package.nix
> @@ -5,6 +5,13 @@
>    callPackage,
>    makeDesktopItem,
>    copyDesktopItems,
> +
> +  # Needed for update.

```suggestion
  # Needed for update script
```
