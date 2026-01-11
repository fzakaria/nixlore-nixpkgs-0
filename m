From: "bitbloxhub" <bitbloxhub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.jupyter-api-nvim: init at 2026-01-10
Date: Sun, 11 Jan 2026 20:45:52 +0000
Message-ID: <478850.rc2680248783@nixpkgs.nixlore.dev>
In-Reply-To: <478850.rc2679500985@nixpkgs.nixlore.dev>
References: <478850@nixpkgs.nixlore.dev> <478850.rc2679500985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478850#discussion_r2680248783
X-GitHub-Login: bitbloxhub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/jupyter-api-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/jupyter-api-nvim/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +      attrPath = "vimPlugins.jupyter-api-nvim.jupyter-api-nvim-lib";
> +    };
> +
> +    # needed for the update script
> +    inherit jupyter-api-nvim-lib;
> +  };
> +
> +  meta = {

Added.
