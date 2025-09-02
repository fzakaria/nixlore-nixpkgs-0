From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] azure-cli: 2.75.0 -> 2.77.0
Date: Tue, 02 Sep 2025 16:18:54 +0000
Message-ID: <439522.rc2316583131@nixpkgs.nixlore.dev>
In-Reply-To: <439522.patch.286615174c6b@nixpkgs.nixlore.dev>
References: <439522@nixpkgs.nixlore.dev> <439522.patch.286615174c6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439522#discussion_r2316583131
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azure-cli/package.nix b/pkgs/by-name/az/azure-cli/package.nix
> @@ -138,6 +139,37 @@ let
> [...]
> +    inherit version;
> +
> +    format = "other"; # we're not building from sdist/wheel
> +
> +    src = py.pkgs.azure-mgmt-resource.src;
> +
> +    # No real build, just symlink all site-packages into one dir
> +    installPhase = ''

install hooks are missing
