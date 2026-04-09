From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] vimPlugins: move non-GitHub plugins back to generated.nix
Date: Thu, 09 Apr 2026 13:09:15 +0000
Message-ID: <508321.rc3058025043@nixpkgs.nixlore.dev>
In-Reply-To: <508321.patch.c2486fd3d7cc@nixpkgs.nixlore.dev>
References: <508321@nixpkgs.nixlore.dev> <508321.patch.c2486fd3d7cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508321#discussion_r3058025043
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/jsonfly-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/jsonfly-nvim/default.nix
> @@ -1,27 +0,0 @@
> [...]
> -
> -  passthru.updateScript = nix-update-script { };
> -
> -  meta = {
> -    description = "Search blazingly fast for JSON / XML / YAML keys via Telescope";
> -    homepage = "https://git.myzel394.app/Myzel394/jsonfly.nvim";
> -    platforms = lib.platforms.all;
> -    maintainers = with lib.maintainers; [ myzel394 ];

Needs an override to add back maintainer if they are still interested
