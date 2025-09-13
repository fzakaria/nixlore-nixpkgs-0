From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mignon-icon-theme: init at 2025-09-22
Date: Sat, 13 Sep 2025 07:07:42 +0000
Message-ID: <442500.rc2345975877@nixpkgs.nixlore.dev>
In-Reply-To: <442500.patch.ebce2492bde7@nixpkgs.nixlore.dev>
References: <442500@nixpkgs.nixlore.dev> <442500.patch.ebce2492bde7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442500#discussion_r2345975877
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mignon-icon-theme/package.nix b/pkgs/by-name/mi/mignon-icon-theme/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  hicolor-icon-theme,
> +  adwaita-icon-theme,
> +  mint-y-icons,
> +}:
> +
> +stdenvNoCC.mkDerivation (finalAttr: {
> +  pname = "mignon-icon-theme";
> +  version = "unstable-2025-09-05";

you must start the version string with a numeric version, or a zero, if there's none
```suggestion
  version = "0-unstable-2025-09-05";
```
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning
