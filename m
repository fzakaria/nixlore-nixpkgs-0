From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-test-driver: fix version in pyproject.toml
Date: Wed, 09 Dec 2026 10:17:53 +0000
Message-ID: <599710.rc4854912700@nixpkgs.nixlore.dev>
In-Reply-To: <599710@nixpkgs.nixlore.dev>
References: <599710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599710#discussion_r4854912700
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

The project name is called `nixos-rebuild` instead of `nixos-rebuild-ng` on purpose. Unless this is needed please revert.
