From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtcreator: 17.0.2 -> 18.0.0
Date: Fri, 14 Nov 2025 05:07:00 +0000
Message-ID: <461366.rc2525756365@nixpkgs.nixlore.dev>
In-Reply-To: <461366.patch.8c9abcdb034f@nixpkgs.nixlore.dev>
References: <461366@nixpkgs.nixlore.dev> <461366.patch.8c9abcdb034f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461366#discussion_r2525756365
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/qtcreator/default.nix b/pkgs/development/tools/qtcreator/default.nix
> @@ -29,24 +29,30 @@
> [...]
> -  version = "17.0.2";
> -
> -  src = fetchurl {
> -    url = "mirror://qt/official_releases/${finalAttrs.pname}/${lib.versions.majorMinor finalAttrs.version}/${finalAttrs.version}/qt-creator-opensource-src-${finalAttrs.version}.tar.xz";
> -    hash = "sha256-sOEY+fuJvnF2KLP5JRwpX6bfQfqLfYEhbi6tg1XlWhM=";
> +  version = "18.0.0";
> +  qtc_src = fetchFromGitHub {
> +    owner = "qt-creator";

Do not use mirrors on GitHub, as their releases are not officially supported.
please check out https://download.qt.io/official_releases/qtcreator/18.0/18.0.0/

https://github.com/qt-creator/qt-creator/releases/tag/v18.0.0
