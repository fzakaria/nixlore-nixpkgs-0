From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {scotch, mumps}: fix musl and static, remove perl by default
Date: Fri, 08 Aug 2025 13:52:09 +0000
Message-ID: <431612.rc2263045318@nixpkgs.nixlore.dev>
In-Reply-To: <431612.rc2261280960@nixpkgs.nixlore.dev>
References: <431612@nixpkgs.nixlore.dev> <431612.rc2261280960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431612#discussion_r2263045318
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scotch/package.nix b/pkgs/by-name/sc/scotch/package.nix
> @@ -24,28 +25,39 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    nativeBuildInputs = [
>      cmake
>      gfortran
> +    bison
> +    flex
> +  ]
> +  ++ lib.optionals withPtScotch [
> +    mpi

Oh wait sorry, i confused you with someone else, sorry! Should have done the PR lookup. I meant @FliegendeWurst, the other nix human i met at GPN! Sorry for the noise...
