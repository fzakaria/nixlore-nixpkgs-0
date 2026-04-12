From: "djmaxus" <djmaxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Sun, 12 Apr 2026 14:59:11 +0000
Message-ID: <506150.rc3069625666@nixpkgs.nixlore.dev>
In-Reply-To: <506150.rc3069609169@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev> <506150.rc3069609169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#discussion_r3069625666
X-GitHub-Login: djmaxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpm/package.nix b/pkgs/by-name/mp/mpm/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +      ];
> +      runScript = lib.getExe deriv;
> +    };
> +  deriv = stdenvNoCC.mkDerivation (finalAttrs: {
> +    pname = "mpm";
> +    version = "2026.3";
> +
> +    strictDeps = true;

@eclairevoyant, it still complains. Don't understand why.

Funny to be saying this about a Nix thing: it works on my machines!
