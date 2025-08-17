From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neolight: init at 1.4.0
Date: Sun, 17 Aug 2025 07:20:54 +0000
Message-ID: <434361.rc2280762941@nixpkgs.nixlore.dev>
In-Reply-To: <434361.patch.f414de75796d@nixpkgs.nixlore.dev>
References: <434361@nixpkgs.nixlore.dev> <434361.patch.f414de75796d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434361#discussion_r2280762941
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/neolight.nix b/nixos/modules/services/x11/neolight.nix
> @@ -0,0 +1,25 @@
> +{
> +  config,
> +  pkgs,
> +  lib,
> +  ...
> +}:
> +
> +with lib;

```suggestion

```
file-wide `with`s are discouraged now (you don't make use of it anyway)
