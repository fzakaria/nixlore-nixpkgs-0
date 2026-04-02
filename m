From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qgis: 3.44.7 -> 4.0.0
Date: Thu, 02 Apr 2026 13:26:32 +0000
Message-ID: <505253.rc3028045946@nixpkgs.nixlore.dev>
In-Reply-To: <505253.patch.23d425708220@nixpkgs.nixlore.dev>
References: <505253@nixpkgs.nixlore.dev> <505253.patch.23d425708220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505253#discussion_r3028045946
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/qgis/unwrapped.nix b/pkgs/applications/gis/qgis/unwrapped.nix
> @@ -201,67 +209,140 @@ mkDerivation rec {
> [...]
>              fix_binary() {
>                local f="$1"
>                [[ -f "$f" ]] || return 0
> -              file "$f" | grep -q "Mach-O" || return 0
> +              file "$f" | grep -q "Mach-O" || return 0  # spellok
> +
> +              # QGIS core libraries
> +              local qgis_libs=(core gui analysis 3d native app python)

```suggestion
              local qgis_libs=(core gui analysis 3d native app)
```
