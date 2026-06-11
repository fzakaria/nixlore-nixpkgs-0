From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] togl, libtogl: init at 0.5.0
Date: Thu, 11 Jun 2026 17:09:46 +0000
Message-ID: <526149.rc3397768349@nixpkgs.nixlore.dev>
In-Reply-To: <526149.patch.4c974e875df8@nixpkgs.nixlore.dev>
References: <526149@nixpkgs.nixlore.dev> <526149.patch.4c974e875df8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526149#discussion_r3397768349
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/togl/package.nix b/pkgs/by-name/to/togl/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  cargoBuildFlags = [
> +    "-p"
> +    "togl-cli"
> +  ];
> +  cargoTestFlags = [
> +    "-p"
> +    "togl-cli"
> +  ];

I think this could just be `buildAndTestSubdir = "crates/togl-cli";`, but maybe not if you're planning on following my comment about a single package with multiple outputs.
