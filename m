From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {libtsm, kmscon}: version bumps
Date: Mon, 29 Dec 2025 14:49:52 +0000
Message-ID: <467831.rc2651137896@nixpkgs.nixlore.dev>
In-Reply-To: <467831.patch.1985024b9e30@nixpkgs.nixlore.dev>
References: <467831@nixpkgs.nixlore.dev> <467831.patch.1985024b9e30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467831#discussion_r2651137896
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libtsm/package.nix b/pkgs/by-name/li/libtsm/package.nix
> @@ -32,4 +38,4 @@ stdenv.mkDerivation {
>      maintainers = [ ];
>      platforms = platforms.linux;

drop `with lib;`
