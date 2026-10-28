From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crowbar-cli: init at 0.1.5
Date: Wed, 28 Oct 2026 03:03:32 +0000
Message-ID: <579696.rc4396479429@nixpkgs.nixlore.dev>
In-Reply-To: <579696.patch.6c684b98b5df@nixpkgs.nixlore.dev>
References: <579696@nixpkgs.nixlore.dev> <579696.patch.6c684b98b5df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579696#discussion_r4396479429
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crowbar-cli/package.nix b/pkgs/by-name/cr/crowbar-cli/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-hvHo/2SB5W+z9hUHrGWsEXn/+o98kzKIsN6ShYJtpd8=";
> +  };
> +
> +  build-system = [ python3Packages.hatchling ];
> +
> +  # standard library only
> +  dependencies = [ ];

Remove
