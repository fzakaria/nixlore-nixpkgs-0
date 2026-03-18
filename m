From: "snhsish" <snhsish@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] better-screenshots: init at 0.1.3
Date: Wed, 18 Mar 2026 17:45:21 +0000
Message-ID: <497659.rc2955186282@nixpkgs.nixlore.dev>
In-Reply-To: <497659.rc2943520218@nixpkgs.nixlore.dev>
References: <497659@nixpkgs.nixlore.dev> <497659.rc2943520218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497659#discussion_r2955186282
X-GitHub-Login: snhsish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/better-screenshots/package.nix b/pkgs/by-name/be/better-screenshots/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    python3Packages.click
> +    python3Packages.pillow
> +    python3Packages.toml
> +    python3Packages.pyyaml
> +    python3Packages.requests
> +  ];
> +
> +  doCheck = false;

the project has no tests in the default build.
