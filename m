From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cliproxyapi: init at 7.2.146
Date: Fri, 21 Aug 2026 20:47:58 +0000
Message-ID: <532540.rc3833609365@nixpkgs.nixlore.dev>
In-Reply-To: <532540.patch.23600640ccea@nixpkgs.nixlore.dev>
References: <532540@nixpkgs.nixlore.dev> <532540.patch.23600640ccea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532540#discussion_r3833609365
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/cliproxyapi.nix b/nixos/tests/cliproxyapi.nix
> @@ -0,0 +1,41 @@
> +{ lib, ... }:
> +{
> +  name = "cliproxyapi";
> +
> +  meta.maintainers = [ lib.maintainers.anish ];
> +
> +  nodes.machine =

```suggestion
  containers.machine =
```
