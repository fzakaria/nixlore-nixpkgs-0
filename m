From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/papra: init
Date: Mon, 17 Aug 2026 02:06:56 +0000
Message-ID: <553492.rc3793424116@nixpkgs.nixlore.dev>
In-Reply-To: <553492.patch.784b5bbf71f1@nixpkgs.nixlore.dev>
References: <553492@nixpkgs.nixlore.dev> <553492.patch.784b5bbf71f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553492#discussion_r3793424116
X-GitHub-Login: ethancedwards8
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

perhaps we can take advantage of? https://github.com/NixOS/nixpkgs/pull/478109

may be as simple as https://github.com/NixOS/nixpkgs/pull/535092
