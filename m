From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.ipynb-nvim: init at 0-unstable-2026-01-31
Date: Fri, 03 Apr 2026 11:06:20 +0000
Message-ID: <506121.rc3032455711@nixpkgs.nixlore.dev>
In-Reply-To: <506121.patch.98edaf40677b@nixpkgs.nixlore.dev>
References: <506121@nixpkgs.nixlore.dev> <506121.patch.98edaf40677b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506121#discussion_r3032455711
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -7102,6 +7089,19 @@ final: prev: {
>      meta.hydraPlatforms = [ ];
>    };
>  
> +  ipynb-nvim = buildVimPlugin {
> +    pname = "ipynb.nvim";
> +    version = "0-unstable-2026-01-31";

todo: The commit message should probably be: `vimPlugins.ipynb-nvim: init at 0-unstable-2026-01-31`.
