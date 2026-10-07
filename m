From: "andreszb" <andreszb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dynacat: init module
Date: Wed, 07 Oct 2026 23:23:14 +0000
Message-ID: <564403.rc4213032486@nixpkgs.nixlore.dev>
In-Reply-To: <564403.rc4179152583@nixpkgs.nixlore.dev>
References: <564403@nixpkgs.nixlore.dev> <564403.rc4179152583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564403#discussion_r4213032486
X-GitHub-Login: andreszb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/dynacat.nix b/nixos/tests/dynacat.nix
> @@ -0,0 +1,95 @@
> +{ config, lib, ... }:
> +
> +{
> +  name = "dynacat";
> +
> +  nodes = {

done, switched to containers
