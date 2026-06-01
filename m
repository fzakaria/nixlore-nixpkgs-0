From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.difftastic-nvim: init at 0.0.9
Date: Mon, 01 Jun 2026 12:05:23 +0000
Message-ID: <526605.rc3333965574@nixpkgs.nixlore.dev>
In-Reply-To: <526605.rc3332995356@nixpkgs.nixlore.dev>
References: <526605@nixpkgs.nixlore.dev> <526605.rc3332995356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526605#discussion_r3333965574
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/difftastic-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/difftastic-nvim/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  };
> +in
> +vimUtils.buildVimPlugin {
> +  pname = "difftastic-nvim";
> +  inherit version src;
> +  dependencies = [
> +    vimPlugins.nui-nvim
> +    vimPlugins.snacks-nvim

(optional dependencies shouldn't be specified in nixpkgs, as for the end user it is hard to uninstall them)
