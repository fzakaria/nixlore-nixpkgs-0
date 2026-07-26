From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netplan: 0.106.1 -> 1.2.2
Date: Sun, 26 Jul 2026 22:44:57 +0000
Message-ID: <521006.rc3653608685@nixpkgs.nixlore.dev>
In-Reply-To: <521006.patch.ab20775a1732@nixpkgs.nixlore.dev>
References: <521006@nixpkgs.nixlore.dev> <521006.patch.ab20775a1732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521006#discussion_r3653608685
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netplan.nix b/nixos/modules/services/networking/netplan.nix
> @@ -0,0 +1,69 @@
> +{
> +  config,
> +  lib,
> +  pkgs,
> +  ...
> +}:
> +
> +with lib;

Please remove this and add the lib. for all the functions that need it. `with lib;` is generally frowned upon and there have been a lot of efforts to remove it from Nixpkgs.

```suggestion

```
