From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] microcad: init at version 0.5.0
Date: Thu, 18 Jun 2026 20:06:04 +0000
Message-ID: <533059.rc3438594955@nixpkgs.nixlore.dev>
In-Reply-To: <533059.patch.394c12f73074@nixpkgs.nixlore.dev>
References: <533059@nixpkgs.nixlore.dev> <533059.patch.394c12f73074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533059#discussion_r3438594955
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/microcad/package.nix b/pkgs/by-name/mi/microcad/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  cargoHash = "sha256-OwPAl8LirPQEQ8ytx/+9OnrdbUagLA25mGMw1z/L6V0=";
> +
> +  dontUseCmakeConfigure = true;
> +  dontUseNinjaBuild = true;
> +  dontUseNinjaInstall = true;
> +  dontUseNinjaCheck = true;
> +

The default build some packages that are useless to end users. Please specify the usful packages via `cargoBuildFlags`.
