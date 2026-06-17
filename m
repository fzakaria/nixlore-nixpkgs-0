From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docker-sbx: init at 0.34.0
Date: Wed, 17 Jun 2026 17:50:43 +0000
Message-ID: <524195.rc3430351147@nixpkgs.nixlore.dev>
In-Reply-To: <524195.rc3430292712@nixpkgs.nixlore.dev>
References: <524195@nixpkgs.nixlore.dev> <524195.rc3430292712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524195#discussion_r3430351147
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docker-sbx/package.nix b/pkgs/by-name/do/docker-sbx/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +      fetchurl {
> +        url = "https://github.com/docker/sbx-releases/releases/download/v${finalAttrs.version}/DockerSandboxes-linux.tar.gz";
> +        hash = "sha256-LaEjgLG3Zpsk/4tqHBgJf+6JwlbG9Q4DTv6Z4deBZBM=";
> +      }
> +    else if stdenv.hostPlatform.system == "aarch64-darwin" then
> +      fetchurl {
> +        url = "https://github.com/docker/sbx-releases/releases/download/v${finalAttrs.version}/DockerSandboxes-darwin.tar.gz";
> +        hash = "sha256-wAfMhHlUDQlSQBxVbne0JT0JSR1Fzkp4gSjYVG4jrEM=";

Thanks! Double-checked on my end and it works
