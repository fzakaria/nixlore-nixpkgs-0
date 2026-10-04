From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dynacat: init module
Date: Sun, 04 Oct 2026 20:16:10 +0000
Message-ID: <564403.rc4179152583@nixpkgs.nixlore.dev>
In-Reply-To: <564403.patch.9ad27931bb48@nixpkgs.nixlore.dev>
References: <564403@nixpkgs.nixlore.dev> <564403.patch.9ad27931bb48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564403#discussion_r4179152583
X-GitHub-Login: SuperSandro2000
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

Can we use containers here?
