From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-talk-desktop: add darwin support
Date: Fri, 21 Nov 2025 13:51:45 +0000
Message-ID: <442932.rc2549831318@nixpkgs.nixlore.dev>
In-Reply-To: <442932.patch.b031816f58e7@nixpkgs.nixlore.dev>
References: <442932@nixpkgs.nixlore.dev> <442932.patch.b031816f58e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442932#discussion_r2549831318
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix b/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix
> @@ -21,97 +21,139 @@
> [...]
> +      hash = "sha256-QKbg5vHLuxLpngrHom/odWw9RK43jhZsEg7Df5c7db0=";
> +      stripRoot = false;
> +    };
> +    darwin = fetchurl {
> +      url = "https://github.com/nextcloud-releases/talk-desktop/releases/download/v${version}/Nextcloud.Talk-macos-universal.dmg";
> +      hash = "sha256-FgiUb2MNEqmbK4BphHQ7M2IeN7Vg1NQ9FR9UO4AfvNs=";
> +    };
>    };

```suggestion
  };

```
