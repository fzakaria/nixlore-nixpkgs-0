From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pesde: init at 0.7.3
Date: Wed, 22 Apr 2026 09:43:27 +0000
Message-ID: <512280.rc3123026868@nixpkgs.nixlore.dev>
In-Reply-To: <512280.patch.1021584703a5@nixpkgs.nixlore.dev>
References: <512280@nixpkgs.nixlore.dev> <512280.patch.1021584703a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512280#discussion_r3123026868
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/pesde/package.nix b/pkgs/by-name/pe/pesde/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    sqlite
> +  ];
> +  buildFeatures = [ "bin" ];
> +  cargoBuildFlags = [
> +    "--bin"
> +    "pesde"
> +  ];
> +  doCheck = false;

Why is check disabled?
