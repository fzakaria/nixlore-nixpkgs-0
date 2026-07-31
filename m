From: "jemand771" <jemand771@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headlamp: 0.43.0 -> 0.44.0
Date: Fri, 31 Jul 2026 10:50:26 +0000
Message-ID: <547527.rc3689902140@nixpkgs.nixlore.dev>
In-Reply-To: <547527.patch.ecd1ff9d0b69@nixpkgs.nixlore.dev>
References: <547527@nixpkgs.nixlore.dev> <547527.patch.ecd1ff9d0b69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547527#discussion_r3689902140
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/headlamp/package.nix b/pkgs/by-name/he/headlamp/package.nix
> @@ -17,7 +17,8 @@ buildNpmPackage {
>  
>    sourceRoot = "${headlamp-server.src.name}/app";
>  
> -  npmDepsHash = "sha256-gZr+ni3dmrjqHDwoFxgGM0/Kf3R1Qy2SZetLtGtDY+0=";
> +  npmDepsHash = "sha256-2seD9/MrLcLhb46pHmYZCMYynWtAO2HRv6r8bg6rf70=";
> +  npmDepsFetcherVersion = 3;

why 3? I thought there only were 1 and 2?
(although some other places in nixpkgs _do_ use 3 aswell, which I also don't understand)
