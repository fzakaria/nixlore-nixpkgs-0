From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql: security patches of 2026-05-14
Date: Fri, 15 May 2026 07:15:29 +0000
Message-ID: <520239.rc3246520793@nixpkgs.nixlore.dev>
In-Reply-To: <520239.patch.fd6286751aff@nixpkgs.nixlore.dev>
References: <520239@nixpkgs.nixlore.dev> <520239.patch.fd6286751aff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520239#discussion_r3246520793
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/15.nix b/pkgs/servers/sql/postgresql/15.nix
> @@ -1,7 +1,7 @@
>  import ./generic.nix {
> -  version = "15.17";
> -  rev = "refs/tags/REL_15_17";
> -  hash = "sha256-IxvCNJfTbbKT/2dFnNLk3fNUYDaRwHQeeAmvGc1w/OY=";
> +  version = "15.18";
> +  rev = "refs/tags/REL_15_18";
> +  hash = "sha256-fjoboaUhrHFDqusmIXzSS5ZnIpSRHO9+qcqvkchl2dM=";

You re-used the hash for v14 for v15 here, that's why the patch didn't apply. Will push the right hash immediately.
