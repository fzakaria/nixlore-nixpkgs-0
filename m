From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthingtray: migrate to by-name
Date: Thu, 12 Feb 2026 03:07:25 +0000
Message-ID: <435073.rc2796555325@nixpkgs.nixlore.dev>
In-Reply-To: <435073@nixpkgs.nixlore.dev>
References: <435073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435073#discussion_r2796555325
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chiaki-ng/package.nix b/pkgs/by-name/ch/chiaki-ng/package.nix
> @@ -125,4 +125,4 @@ stdenv.mkDerivation (finalAttrs: {
>      platforms = lib.platforms.linux;
>      mainProgram = "chiaki";
>    };
> -})

this should be dropped, already migrated to by-name
