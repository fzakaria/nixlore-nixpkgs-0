From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waypaper-engine: init at 3.0.0
Date: Wed, 03 Jun 2026 05:11:40 +0000
Message-ID: <527401.rc3346068619@nixpkgs.nixlore.dev>
In-Reply-To: <527401.patch.98ada3a54202@nixpkgs.nixlore.dev>
References: <527401@nixpkgs.nixlore.dev> <527401.patch.98ada3a54202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527401#discussion_r3346068619
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waypaper-engine/package.nix b/pkgs/by-name/wa/waypaper-engine/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +      "-s"
> +      "-w"
> +      "-X main.version=${version}"
> +    ];
> +
> +  });
> +in
> +stdenv.mkDerivation (finalAttrs: rec {

Don't use both finalAttrs and rec.
