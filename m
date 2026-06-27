From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lore, nixos/loreserver, nixosTests.loreserver: init at 0.8.4
Date: Sat, 27 Jun 2026 16:26:05 +0000
Message-ID: <532842.rc3486377865@nixpkgs.nixlore.dev>
In-Reply-To: <532842.rc3478816990@nixpkgs.nixlore.dev>
References: <532842@nixpkgs.nixlore.dev> <532842.rc3478816990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532842#discussion_r3486377865
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/lore/package.nix b/pkgs/by-name/lo/lore/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +  nativeBuildInputs = [
> +    rustPlatform.bindgenHook
> +    installShellFiles
> +  ];
> +
> +  cargoBuildFlags = [
> +    "--package=lore-client"
> +    "--package=lore-server"

Done.
