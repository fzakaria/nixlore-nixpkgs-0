From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cspell: migrate from nodePackages
Date: Wed, 01 Oct 2025 22:05:24 +0000
Message-ID: <447840.rc2396017890@nixpkgs.nixlore.dev>
In-Reply-To: <447840.patch.f3fa5ff106d9@nixpkgs.nixlore.dev>
References: <447840@nixpkgs.nixlore.dev> <447840.patch.f3fa5ff106d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447840#discussion_r2396017890
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cs/cspell/package.nix b/pkgs/by-name/cs/cspell/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +  buildInputs = [
> +    nodejs
> +  ];
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    pnpm --filter "cspell..." build

Is it not possible to pass build flags to pnpm's build hook?
