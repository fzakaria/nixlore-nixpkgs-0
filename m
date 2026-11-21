From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ghostfolio: init
Date: Sat, 21 Nov 2026 18:43:46 +0000
Message-ID: <583440.rc4654354543@nixpkgs.nixlore.dev>
In-Reply-To: <583440.patch.60ddd7d4ebe4@nixpkgs.nixlore.dev>
References: <583440@nixpkgs.nixlore.dev> <583440.patch.60ddd7d4ebe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583440#discussion_r4654354543
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ghostfolio.nix b/nixos/tests/ghostfolio.nix
> @@ -0,0 +1,27 @@
> +{ pkgs, ... }:
> +{
> +  name = "ghostfolio";
> +
> +  nodes.machine = {

Can we use lightweight containers instead?
