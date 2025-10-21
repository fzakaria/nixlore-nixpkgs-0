From: "jasonxue1" <jasonxue1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autoupnp: init at 0.5.1
Date: Tue, 21 Oct 2025 14:26:57 +0000
Message-ID: <454205.rc2448565885@nixpkgs.nixlore.dev>
In-Reply-To: <454205.patch.980873322d12@nixpkgs.nixlore.dev>
References: <454205@nixpkgs.nixlore.dev> <454205.patch.980873322d12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454205#discussion_r2448565885
X-GitHub-Login: jasonxue1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autoupnp/package.nix b/pkgs/by-name/au/autoupnp/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  pkg-config,
> +  miniupnpc,
> +  nix-update-script,
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "autoupnp";
> +  version = "0.5.1";

use `finalAttrs` instead of `rec`
