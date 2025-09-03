From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] azure-cli: 2.75.0 -> 2.77.0
Date: Wed, 03 Sep 2025 12:12:50 +0000
Message-ID: <439522.rc2318772782@nixpkgs.nixlore.dev>
In-Reply-To: <439522.rc2316583131@nixpkgs.nixlore.dev>
References: <439522@nixpkgs.nixlore.dev> <439522.rc2316583131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439522#discussion_r2318772782
X-GitHub-Login: ulrikstrid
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

Added hooks
