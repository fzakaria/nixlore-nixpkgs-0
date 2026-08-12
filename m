From: "DerGrumpf" <DerGrumpf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pumpkin: init at 0-unstable-2026-07-25; nixos/pumpkin: init module
Date: Wed, 12 Aug 2026 10:25:08 +0000
Message-ID: <545183.rc3765559371@nixpkgs.nixlore.dev>
In-Reply-To: <545183.rc3757474079@nixpkgs.nixlore.dev>
References: <545183@nixpkgs.nixlore.dev> <545183.rc3757474079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545183#discussion_r3765559371
X-GitHub-Login: DerGrumpf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pumpkin-mc/package.nix b/pkgs/by-name/pu/pumpkin-mc/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  cargoHash = "sha256-xLFfb6ufSw6M6GIMcfvGfVYwN8kccK4+ufwHjdrLJxI=";
> +
> +  cargoBuildFlags = [
> +    "--package"
> +    "pumpkin"
> +  ];
> +
> +  doCheck = false;

I enabled it now, i guess i did it because it compiles faster :D
