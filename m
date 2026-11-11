From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aprs-symbols: init at 2024-unstable
Date: Wed, 11 Nov 2026 23:03:52 +0000
Message-ID: <526385.rc4544185283@nixpkgs.nixlore.dev>
In-Reply-To: <526385.patch.33fc0d9c2a0c@nixpkgs.nixlore.dev>
References: <526385@nixpkgs.nixlore.dev> <526385.patch.33fc0d9c2a0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526385#discussion_r4544185283
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/aprs-symbols/package.nix b/pkgs/by-name/ap/aprs-symbols/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  lib,
> +  stdenvNoCC,
> +  fetchFromGitHub,
> +}:
> +
> +stdenvNoCC.mkDerivation {
> +  pname = "aprs-symbols";
> +  version = "2024-unstable";

Please read the contributing guide on how to correctly use the unstable format.
