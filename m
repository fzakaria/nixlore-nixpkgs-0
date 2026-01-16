From: "chordtoll" <chordtoll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frodo4: init at 4.5
Date: Fri, 16 Jan 2026 06:30:52 +0000
Message-ID: <480501.rc2697172351@nixpkgs.nixlore.dev>
In-Reply-To: <480501.rc2696301733@nixpkgs.nixlore.dev>
References: <480501@nixpkgs.nixlore.dev> <480501.rc2696301733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480501#discussion_r2697172351
X-GitHub-Login: chordtoll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frodo4/package.nix b/pkgs/by-name/fr/frodo4/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    autoconf
> +    automake
> +    pkg-config
> +    SDL2
> +    wrapGAppsHook3
> +  ];
> +
> +  configureScript = "./autogen.sh";

The script is present inside of the source code - the upstream's build instructions are `./autogen.sh; make; make install`.
