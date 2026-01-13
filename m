From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fakeredis: 2.30.3 -> 2.32.0
Date: Tue, 13 Jan 2026 13:05:10 +0000
Message-ID: <453089.rc2686334423@nixpkgs.nixlore.dev>
In-Reply-To: <453089.patch.40c0bbc6b59f@nixpkgs.nixlore.dev>
References: <453089@nixpkgs.nixlore.dev> <453089.patch.40c0bbc6b59f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453089#discussion_r2686334423
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fakeredis/default.nix b/pkgs/development/python-modules/fakeredis/default.nix
> @@ -27,14 +28,15 @@ buildPythonPackage rec {
> [...]
>    };
>  
>    build-system = [ hatchling ];
>  
>    dependencies = [
>      redis
>      sortedcontainers
> +    valkey

This is an optional dependency.
```suggestion
```
