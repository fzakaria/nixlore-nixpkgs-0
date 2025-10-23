From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grooveauthor: init at 1.1.3
Date: Thu, 23 Oct 2025 14:56:03 +0000
Message-ID: <443511.rc2455450610@nixpkgs.nixlore.dev>
In-Reply-To: <443511.rc2353200632@nixpkgs.nixlore.dev>
References: <443511@nixpkgs.nixlore.dev> <443511.rc2353200632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443511#discussion_r2455450610
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grooveauthor-bin/package.nix b/pkgs/by-name/gr/grooveauthor-bin/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +    copyDesktopItems
> +    makeWrapper
> +    stdenv.cc.cc
> +    wrapGAppsHook3
> +  ];
> +
> +  desktopItems = [
> +    (makeDesktopItem {

Had to revert this actually. It did not copy the desktop file and using `let desktopItem = …; in` would result in slightly more lines.
