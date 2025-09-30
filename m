From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.redis-om: fix pythonImportsCheck
Date: Tue, 30 Sep 2025 17:07:29 +0000
Message-ID: <447515.rc2392288265@nixpkgs.nixlore.dev>
In-Reply-To: <447515.patch.fab6bb5d81b8@nixpkgs.nixlore.dev>
References: <447515@nixpkgs.nixlore.dev> <447515.patch.fab6bb5d81b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447515#discussion_r2392288265
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/redis-om/default.nix b/pkgs/development/python-modules/redis-om/default.nix
> @@ -68,10 +65,7 @@ buildPythonPackage rec {
>    # https://github.com/redis/redis-om-python/issues/532
>    doCheck = false;
>  
> -  pythonImportsCheck = [
> -    "aredis_om"
> -    "redis_om"

Upstream distributes both of these on PyPI. Maybe there's something wrong with our `preBuild`?
