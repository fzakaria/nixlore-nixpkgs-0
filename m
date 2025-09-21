From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uradvd: 0-unstable-2025-08-16 -> r26-1e64364d
Date: Sun, 21 Sep 2025 10:07:33 +0000
Message-ID: <443901.rc2366158677@nixpkgs.nixlore.dev>
In-Reply-To: <443901.rc2365546158@nixpkgs.nixlore.dev>
References: <443901@nixpkgs.nixlore.dev> <443901.rc2365546158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443901#discussion_r2366158677
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ur/uradvd/package.nix b/pkgs/by-name/ur/uradvd/package.nix
> @@ -2,17 +2,25 @@
> [...]
> -stdenv.mkDerivation {
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "uradvd";
> -  version = "0-unstable-2025-08-16";
> +  version = "r26-1e64364d";
> +
> +  nativeBuildInputs = [
> +    git

resolved in 32cf96dd3ba32c342e849619519910d74973ecec
