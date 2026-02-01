From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] various: move qt6 applications to by-name, part 2
Date: Sun, 01 Feb 2026 20:44:51 +0000
Message-ID: <485734.rc2751928596@nixpkgs.nixlore.dev>
In-Reply-To: <485734.rc2751321881@nixpkgs.nixlore.dev>
References: <485734@nixpkgs.nixlore.dev> <485734.rc2751321881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485734#discussion_r2751928596
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11030,8 +11030,6 @@ with pkgs;
>  
>    plover = recurseIntoAttrs (libsForQt5.callPackage ../applications/misc/plover { });
>  
> -  pokefinder = qt6Packages.callPackage ../tools/games/pokefinder { };

dropped
