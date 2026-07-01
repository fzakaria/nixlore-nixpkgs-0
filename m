From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] any-listen: init at 0.7.1
Date: Wed, 01 Jul 2026 10:09:10 +0000
Message-ID: <529016.rc3505000616@nixpkgs.nixlore.dev>
In-Reply-To: <529016.patch.675004e1d78b@nixpkgs.nixlore.dev>
References: <529016@nixpkgs.nixlore.dev> <529016.patch.675004e1d78b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529016#discussion_r3505000616
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ay/any-listen/package.nix b/pkgs/by-name/ay/any-listen/package.nix
> @@ -0,0 +1,158 @@
> [...]
> +
> +let
> +  electron = electron_40;
> +  pnpm = pnpm_10_29_2;
> +in
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "any-listen";
> +  version = "0.7.0-beta.28";

The latest version would be 0.7.1
