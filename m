From: "joostn" <joostn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluida-lv2: new package (FluidSynth as an LV2 plugin)
Date: Fri, 19 Dec 2025 05:52:56 +0000
Message-ID: <457790.rc2633740432@nixpkgs.nixlore.dev>
In-Reply-To: <457790.rc2632870171@nixpkgs.nixlore.dev>
References: <457790@nixpkgs.nixlore.dev> <457790.rc2632870171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457790#discussion_r2633740432
X-GitHub-Login: joostn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluida-lv2/package.nix b/pkgs/by-name/fl/fluida-lv2/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    cairo
> +    fluidsynth
> +    libX11
> +    lv2
> +    pkg-config

Indeed!
