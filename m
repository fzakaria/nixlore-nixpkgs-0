From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bandcamp-dl: init at 0.0.17
Date: Sun, 30 Nov 2025 18:21:17 +0000
Message-ID: <466547.rc2574441528@nixpkgs.nixlore.dev>
In-Reply-To: <466547.patch.69a3a34adef8@nixpkgs.nixlore.dev>
References: <466547@nixpkgs.nixlore.dev> <466547.patch.69a3a34adef8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466547#discussion_r2574441528
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bandcamp-dl/package.nix b/pkgs/by-name/ba/bandcamp-dl/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +      propagatedBuildInputs = with python313Packages; [
> +        six
> +        unidecode
> +      ];
> +
> +      doCheck = false;
> +    };
> +in

this should probably be its own package in python-modules with tests+metadata.

also, use the original (github, gitlab, etc) source instead of pypi when possible
