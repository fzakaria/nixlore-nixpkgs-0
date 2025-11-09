From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.{floaterm,volt}: init
Date: Sun, 09 Nov 2025 15:00:22 +0000
Message-ID: <459904.rc2508108236@nixpkgs.nixlore.dev>
In-Reply-To: <459904.patch.0771b8c0eab6@nixpkgs.nixlore.dev>
References: <459904@nixpkgs.nixlore.dev> <459904.patch.0771b8c0eab6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459904#discussion_r2508108236
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -22234,6 +22247,19 @@ final: prev: {
> [...]
> +      repo = "volt";
> +      rev = "620de1321f275ec9d80028c68d1b88b409c0c8b1";
> +      sha256 = "16fwa08k396qq8xw4vy3a8xlyhkjm4sypjr5q3mfnr0pwkbshxp5";
> +    };
> +    meta.homepage = "https://github.com/nvzone/volt/";
> +    meta.hydraPlatforms = [ ];
> +  };
> +

we have this as `nvzone-volt` atm
