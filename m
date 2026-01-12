From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Mon, 12 Jan 2026 22:44:05 +0000
Message-ID: <479368.rc2684151482@nixpkgs.nixlore.dev>
In-Reply-To: <479368.patch.c2232b19a969@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev> <479368.patch.c2232b19a969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#discussion_r2684151482
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hytale-launcher/package.nix b/pkgs/by-name/hy/hytale-launcher/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +  glib,
> +  webkitgtk_4_1,
> +  xdg-utils,
> +}:
> +
> +let
> +  version = "2026.01.12.e43ec47";
> +  versionHyphenated = "2026.01.12-e43ec47";

For the update script it's easier if we have a single source of truth for the version. I think we should stick to only the hypenated format as this is what the source uses. I don't think it violates [version guidelines](https://github.com/NixOS/nixpkgs/blob/383121c4d816a9e95bdac3beaba1eb46989293dc/pkgs/README.md#versioning) so use this format for the package's version too.

```suggestion
  version = "2026.01.12-e43ec47";
```
