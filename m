From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-test-driver: fix version in pyproject.toml
Date: Wed, 09 Dec 2026 16:29:19 +0000
Message-ID: <599710.rc4859918999@nixpkgs.nixlore.dev>
In-Reply-To: <599710.rc4854912700@nixpkgs.nixlore.dev>
References: <599710@nixpkgs.nixlore.dev> <599710.rc4854912700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599710#discussion_r4859918999
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/pyproject.toml b/pkgs/by-name/ni/nixos-rebuild-ng/src/pyproject.toml
> @@ -3,7 +3,7 @@ requires = ["setuptools"]
>  build-backend = "setuptools.build_meta"
>  
>  [project]
> -name = "nixos-rebuild"
> +name = "nixos-rebuild-ng"

The package names are `nixos_rebuild` and also eventually I will need to move the package back from `nixos-rebuild-ng` to `nixos-rebuild` (it is a long time in my TODO list).
