From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rumno: init at 0-unstable-2025-08-13
Date: Thu, 14 Aug 2025 07:27:47 +0000
Message-ID: <433540.rc2275725502@nixpkgs.nixlore.dev>
In-Reply-To: <433540.patch.5338dc64c253@nixpkgs.nixlore.dev>
References: <433540@nixpkgs.nixlore.dev> <433540.patch.5338dc64c253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433540#discussion_r2275725502
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/rumno.nix b/nixos/modules/services/misc/rumno.nix
> @@ -0,0 +1,66 @@
> +{
> +  config,
> +  lib,
> +  pkgs,
> +  ...
> +}:
> +
> +with lib;

https://nix.dev/guides/best-practices#with-scopes

I don't think you need `with lib;` here.
