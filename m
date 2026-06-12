From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openapi-changes: 0.0.78 -> 0.2.6
Date: Fri, 12 Jun 2026 20:14:24 +0000
Message-ID: <520193.rc3406008070@nixpkgs.nixlore.dev>
In-Reply-To: <520193.rc3382395977@nixpkgs.nixlore.dev>
References: <520193@nixpkgs.nixlore.dev> <520193.rc3382395977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520193#discussion_r3406008070
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openapi-changes/package.nix b/pkgs/by-name/op/openapi-changes/package.nix
> @@ -9,27 +9,50 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "pb33f";
>      repo = "openapi-changes";
>      rev = "v${finalAttrs.version}";
> -    hash = "sha256-Ct4VyYFqdMmROg9SE/pFNOJozSkQtKpgktJVgvtW/HA=";
> +    hash = "sha256-zPDZFJuru67rw4xFSa4tMucmHiin27a112wdCpIpjiQ=";
>    };

This can lead to nondeterministic hashes, see https://github.com/NixOS/nixpkgs/issues/8567. I think the current solution is preferable.
