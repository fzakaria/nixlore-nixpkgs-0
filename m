From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.artio-nvim: init at 2025-12-28
Date: Mon, 29 Dec 2025 10:09:41 +0000
Message-ID: <474917.rc2650627926@nixpkgs.nixlore.dev>
In-Reply-To: <474917.patch.2b937dfbb4bd@nixpkgs.nixlore.dev>
References: <474917@nixpkgs.nixlore.dev> <474917.patch.2b937dfbb4bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474917#discussion_r2650627926
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -196,6 +195,14 @@ assertNoAdditions {
>      ];
>    };
>  
> +  artio-nvim = super.artio-nvim.overrideAttrs {
> +    # Requires extui enabled

For anyone curious, `extui` is not an external dependency, but `require("vim._extui").enable(...)`
