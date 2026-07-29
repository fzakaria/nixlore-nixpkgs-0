From: "Ruddickmg" <Ruddickmg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.hermes-nvim: init at 0.12.1
Date: Wed, 29 Jul 2026 17:11:51 +0000
Message-ID: <546167.rc3676521646@nixpkgs.nixlore.dev>
In-Reply-To: <546167.rc3674027283@nixpkgs.nixlore.dev>
References: <546167@nixpkgs.nixlore.dev> <546167.rc3674027283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546167#discussion_r3676521646
X-GitHub-Login: Ruddickmg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/hermes-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/hermes-nvim/default.nix
> @@ -0,0 +1,146 @@
> [...]
> +
> +  cargoHash = "sha256-cKMurBrYpCv0F6AvAKycsCFbY1tl35WNgyBwh5T3oao=";
> +
> +  cargoBuildFeatures = [ "with-icons" ];
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [ neovim ];

I thought nvim_oxi needed it, but it seems to build without it. removing
