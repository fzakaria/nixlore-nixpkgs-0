From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: drop/fix packages with 404 github repo
Date: Mon, 25 May 2026 08:47:25 +0000
Message-ID: <523922.rc3297073310@nixpkgs.nixlore.dev>
In-Reply-To: <523922.patch.2548b95848b0@nixpkgs.nixlore.dev>
References: <523922@nixpkgs.nixlore.dev> <523922.patch.2548b95848b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523922#discussion_r3297073310
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -629,7 +629,6 @@
>    ./services/display-managers/plasma-login-manager.nix
>    ./services/display-managers/sddm.nix
>    ./services/editors/emacs.nix
> -  ./services/editors/haste.nix

Commit title should be nixos/haste, haste: drop
