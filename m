From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bentopdf: init at 1.11.2, nixos/bentopdf: init
Date: Sat, 03 Jan 2026 22:33:26 +0000
Message-ID: <454213.rc2659187445@nixpkgs.nixlore.dev>
In-Reply-To: <454213.patch.fe8255d90ba5@nixpkgs.nixlore.dev>
References: <454213@nixpkgs.nixlore.dev> <454213.patch.fe8255d90ba5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454213#discussion_r2659187445
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bentopdf/package.nix b/pkgs/by-name/be/bentopdf/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    repo = "bentopdf";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-vSwjQWwxjYMjFIt30BqwaMo4M9hrjFLTNVwtObwOHkI=";
> +  };
> +  npmDepsHash = "sha256-rGafLfp+RzR8x8iFIDactIv+bVPEo9XH0l0eJc31JkE=";
> +
> +  npmBuildScript = "build";
> +  npmBuildFlags = [

should we enable `SIMPLE_MODE=true` by default? or have this as a parameter?
https://www.bentopdf.com/docs/self-hosting/#configuration-options
