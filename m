From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Nix 2.24 removal
Date: Fri, 29 Aug 2025 13:59:13 +0000
Message-ID: <437039.rc2310244244@nixpkgs.nixlore.dev>
In-Reply-To: <437039.rc2307218042@nixpkgs.nixlore.dev>
References: <437039@nixpkgs.nixlore.dev> <437039.rc2307218042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437039#discussion_r2310244244
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/release.nix b/lib/tests/release.nix
> @@ -9,7 +9,7 @@
>    pkgsBB ? pkgs.pkgsBuildBuild,
>    nix ? pkgs-nixVersions.stable,
>    nixVersions ? [
> -    pkgs-nixVersions.nix_2_24
> +    pkgs-nixVersions.nix_2_28

see https://github.com/NixOS/nixpkgs/pull/438271
