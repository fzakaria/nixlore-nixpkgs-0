From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] OpenOrbitalOptimizer: 0.1.0 -> 0.2.0
Date: Wed, 24 Sep 2025 13:07:43 +0000
Message-ID: <445777.rc2375739264@nixpkgs.nixlore.dev>
In-Reply-To: <445777.rc2375722475@nixpkgs.nixlore.dev>
References: <445777@nixpkgs.nixlore.dev> <445777.rc2375722475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445777#discussion_r2375739264
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/integratorxx/package.nix b/pkgs/by-name/in/integratorxx/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  doCheck = true;
> +
> +  meta = {
> +    description = "Reusable DFT Grids for the Masses";
> +    homepage = "https://github.com/wavefunction91/IntegratorXX";
> +    license = lib.licenses.bsd3;
> +    platforms = [ "x86_64-linux" ];

Honestly convenience at the moment. I don't want to be dealing with Darwin builds and the chances that anyone is doing HPC quantum chemistry on anything else than x86_64 are minuscle. But yeah, it could work on other systems.
