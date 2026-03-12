From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prefetch-npm-deps: support file: scheme for dependencies
Date: Thu, 12 Mar 2026 08:11:19 +0000
Message-ID: <484423.rc2922957372@nixpkgs.nixlore.dev>
In-Reply-To: <484423.patch.2c5281616010@nixpkgs.nixlore.dev>
References: <484423@nixpkgs.nixlore.dev> <484423.patch.2c5281616010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484423#discussion_r2922957372
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/prefetch-npm-deps/default.nix b/pkgs/build-support/node/prefetch-npm-deps/default.nix
> @@ -195,6 +195,28 @@
>  
>            hash = "sha256-QGObVDd9qVtf/U78+ayP6RHVWsU+HXhg70BFblQ1PZs=";
>          };
> +
> +        # Test lockfiles with file: dependencies
> +        fileDependenciesV1 = makeTest {
> +          name = "file-dependecies-lockfile-v1";

nit, also the other below.
```suggestion
          name = "file-dependencies-lockfile-v1";
```
