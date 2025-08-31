From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaml2nix: init at 0.3.0
Date: Sun, 31 Aug 2025 23:16:16 +0000
Message-ID: <438167.rc2312668645@nixpkgs.nixlore.dev>
In-Reply-To: <438167.patch.3beea729d634@nixpkgs.nixlore.dev>
References: <438167@nixpkgs.nixlore.dev> <438167.patch.3beea729d634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438167#discussion_r2312668645
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yaml2nix/package.nix b/pkgs/by-name/ya/yaml2nix/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +        yaml2nix test.yaml > test.nix
> +
> +        diff test.nix expected.nix && touch $out
> +      '';
> +    };
> +    updateScript = nix-update-script { };
> +  };

Version check hook id the program supports it
