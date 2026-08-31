From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodebb: init at 4.15.1
Date: Mon, 31 Aug 2026 22:18:59 +0000
Message-ID: <556079.rc3898910430@nixpkgs.nixlore.dev>
In-Reply-To: <556079.patch.d6a13c55b6cf@nixpkgs.nixlore.dev>
References: <556079@nixpkgs.nixlore.dev> <556079.patch.d6a13c55b6cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556079#discussion_r3898910430
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nodebb/package.nix b/pkgs/by-name/no/nodebb/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +  npmDepsHash = "sha256-p6PhfuLBJFHl2cgXhqHjSuVQsFeNZNdmRK89tWwu1Os=";
> +  npmInstallFlags = [ "--omit=dev" ];
> +  makeCacheWritable = true;
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    python3
> +    makeBinaryWrapper

nit: sort package list by name
