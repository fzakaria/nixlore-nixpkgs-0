From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vortex: init at 2.4.0
Date: Thu, 30 Jul 2026 06:14:09 +0000
Message-ID: <491344.rc3680418941@nixpkgs.nixlore.dev>
In-Reply-To: <491344.rc3670020829@nixpkgs.nixlore.dev>
References: <491344@nixpkgs.nixlore.dev> <491344.rc3670020829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491344#discussion_r3680418941
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/vortex/package.nix b/pkgs/by-name/vo/vortex/package.nix
> @@ -0,0 +1,434 @@
> [...]
> +    url = "https://nexus-mods.github.io/duckdb-level-pivot/current_release/v1.5.1/linux_amd64/level_pivot.duckdb_extension.gz";
> +    hash = "sha256-+CKjeCbhl1VXrv+7MPwaea1KEEi0VaQpugtr8DEBMGU=";
> +  };
> +
> +  # pnpm's deploy command needs the original archives for Git-hosted
> +  # dependencies. fetchPnpmDeps installs their contents but does not retain
> +  # those archives in the form deploy expects.
> +  gitDependencyTarballs = [

We can't have this from upstream? Or is this not planned? I would prefer to use the same versions as upstream
