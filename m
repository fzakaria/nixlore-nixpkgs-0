From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vellum: init at 0.6.0, nixos/vellum: init module
Date: Sat, 15 Aug 2026 02:17:50 +0000
Message-ID: <552415.rc3788236956@nixpkgs.nixlore.dev>
In-Reply-To: <552415.rc3788215036@nixpkgs.nixlore.dev>
References: <552415@nixpkgs.nixlore.dev> <552415.rc3788215036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552415#discussion_r3788236956
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vellum/package.nix b/pkgs/by-name/ve/vellum/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +      isc
> +      mit
> +    ];
> +    maintainers = with lib.maintainers; [ poz ];
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"
> +    ];

i think in nixpkgs we're generally okay with trying to allow things that upstream might not want for their development, though of course if upstream gets a bug report they're welcome to tell people that that platform is unsupported. we don't really assume everything can be built for every platform, but i think it's preferable to default to assuming that things *can* be built in nixpkgs if there's not some technical reason to limit it. will happily defer to others if they feel more strongly, though.
