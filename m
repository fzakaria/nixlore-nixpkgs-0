From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] notblood: init at 1.0.0
Date: Wed, 01 Jul 2026 09:46:52 +0000
Message-ID: <525870.rc3504868170@nixpkgs.nixlore.dev>
In-Reply-To: <525870.patch.6e3925b6ff39@nixpkgs.nixlore.dev>
References: <525870@nixpkgs.nixlore.dev> <525870.patch.6e3925b6ff39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525870#discussion_r3504868170
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/notblood/package.nix b/pkgs/by-name/no/notblood/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  fetchFromGitHub,
> +  cmake,
> +  SDL2,
> +  perl,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "dethrace";

This should match the package name
