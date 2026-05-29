From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yarpgen: init at 0-unstable-2025-08-12
Date: Fri, 29 May 2026 23:18:09 +0000
Message-ID: <524615.rc3327364822@nixpkgs.nixlore.dev>
In-Reply-To: <524615.rc3326758784@nixpkgs.nixlore.dev>
References: <524615@nixpkgs.nixlore.dev> <524615.rc3326758784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524615#discussion_r3327364822
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yarpgen/package.nix b/pkgs/by-name/ya/yarpgen/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  stdenv,
> +  fetchFromGitHub,
> +  cmake,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "yarpgen";
> +  version = "2.0";

Actually I'm not sure, see https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning
If I understand this correctly it should be `1.1-unstable-...`, but I think thats not ideal either. Maybe create an issue upstream to ask for a new git tag for version 2.0. This way we wouldn't need to use the unstable version number.
In case no new tag is being created make sure to also update commit message and pr title according to the packaged version
