From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steve: init at 1.5.2
Date: Sat, 10 Oct 2026 23:38:08 +0000
Message-ID: <564960.rc4239602614@nixpkgs.nixlore.dev>
In-Reply-To: <564960.patch.935ffd1b42e0@nixpkgs.nixlore.dev>
References: <564960@nixpkgs.nixlore.dev> <564960.patch.935ffd1b42e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564960#discussion_r4239602614
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/steve/default.nix b/nixos/tests/steve/default.nix
> @@ -0,0 +1,33 @@
> +{ config, lib, ... }:
> +let
> +  pkgs = config.node.pkgs;
> +  steve = pkgs.steve;

```suggestion
  inherit (pkgs) steve;
```
