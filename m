From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix-prefetch-scripts: reduce closure sizes
Date: Sat, 13 Dec 2025 00:05:04 +0000
Message-ID: <462164.rc2615881008@nixpkgs.nixlore.dev>
In-Reply-To: <462164.patch.7e5bb170f70d@nixpkgs.nixlore.dev>
References: <462164@nixpkgs.nixlore.dev> <462164.patch.7e5bb170f70d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462164#discussion_r2615881008
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-prefetch-scripts/default.nix b/pkgs/tools/package-management/nix-prefetch-scripts/default.nix
> @@ -1,18 +1,20 @@
> [...]
>    cacert,
>    coreutils,
>    cvs,
>    darcs,
>    findutils,
>    gawk,
> -  gitMinimal,
> +  git,

By replacing gitMinimal with git, we add back perl and ssh. Do we need that here?
