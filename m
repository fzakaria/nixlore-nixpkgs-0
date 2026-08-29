From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iroh-relay: Add module
Date: Sat, 29 Aug 2026 12:59:13 +0000
Message-ID: <532322.rc3886639157@nixpkgs.nixlore.dev>
In-Reply-To: <532322.patch.5960eb6d4932@nixpkgs.nixlore.dev>
References: <532322@nixpkgs.nixlore.dev> <532322.patch.5960eb6d4932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532322#discussion_r3886639157
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/iroh-relay.nix b/nixos/modules/services/networking/iroh-relay.nix
> @@ -0,0 +1,119 @@
> +{
> +  pkgs,
> +  lib,
> +  ...
> +}:
> +
> +{ config, ... }:

This doesn't look entirely correct. Am I missing something?


```suggestion
  config,
  ...
}:
```
