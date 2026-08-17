From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/papra: init
Date: Mon, 17 Aug 2026 02:35:12 +0000
Message-ID: <553492.rc3793496410@nixpkgs.nixlore.dev>
In-Reply-To: <553492.rc3793424116@nixpkgs.nixlore.dev>
References: <553492@nixpkgs.nixlore.dev> <553492.rc3793424116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553492#discussion_r3793496410
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/papra.nix b/nixos/tests/papra.nix
> @@ -0,0 +1,76 @@
> +{ lib, ... }:
> +{
> +  name = "papra";
> +  meta.maintainers = with lib.maintainers; [ h7x4 ];
> +
> +  nodes.machine = {

Sure
