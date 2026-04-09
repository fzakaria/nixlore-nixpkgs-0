From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] vimPlugins: move non-GitHub plugins back to generated.nix
Date: Thu, 09 Apr 2026 13:19:41 +0000
Message-ID: <508321.rc3058086966@nixpkgs.nixlore.dev>
In-Reply-To: <508321.rc3058023529@nixpkgs.nixlore.dev>
References: <508321@nixpkgs.nixlore.dev> <508321.rc3058023529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508321#discussion_r3058086966
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/sonarlint-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/sonarlint-nvim/default.nix
> @@ -1,28 +0,0 @@
> [...]
> -    extraArgs = [ "--version=branch" ];
> -  };
> -
> -  meta = {
> -    homepage = "https://gitlab.com/schrieveslaach/sonarlint.nvim";
> -    description = "Extensions for the built-in Language Server Protocol support in Neovim for sonarlint-language-server";
> -    license = lib.licenses.gpl3;
> -    maintainers = [ lib.maintainers.sinics ];

I personally don't see much sense in setting maintainers for auto-generated plugins, but added them back
