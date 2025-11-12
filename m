From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] within: init at 1.1.4
Date: Wed, 12 Nov 2025 08:02:17 +0000
Message-ID: <450469.rc2517302467@nixpkgs.nixlore.dev>
In-Reply-To: <450469.rc2512232317@nixpkgs.nixlore.dev>
References: <450469@nixpkgs.nixlore.dev> <450469.rc2512232317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450469#discussion_r2517302467
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/within/package.nix b/pkgs/by-name/wi/within/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "sjmulder";
> +    repo = "within";
> +    tag = finalAttrs.version;
> +    hash = "sha256-UyOgEe07K1LW5IbB7ngxelp+9Njq/NPPkWw3sxAQyVY=";
> +  };
> +

Cool!

We can use that if it builds.
