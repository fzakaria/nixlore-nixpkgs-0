From: "vimlinuz" <vimlinuz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.filemention-nvim: init at 0-unstable-2026-05-21
Date: Tue, 26 May 2026 16:35:39 +0000
Message-ID: <524494.rc3305352153@nixpkgs.nixlore.dev>
In-Reply-To: <524494.rc3305343309@nixpkgs.nixlore.dev>
References: <524494@nixpkgs.nixlore.dev> <524494.rc3305343309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524494#discussion_r3305352153
X-GitHub-Login: vimlinuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1478,6 +1434,10 @@ assertNoAdditions {
>      };
>    });
>  
> +  filemention-nvim = super.filemention-nvim.overrideAttrs {
> +    checkInputs = self.fff-nvim;
> +  };
> +

it is optional according to docs in that plugin
