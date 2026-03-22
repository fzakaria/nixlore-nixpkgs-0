From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stirling-pdf: 2.6.0 -> 2.8.0; nixos/stirling-pdf: add integration tests
Date: Sun, 22 Mar 2026 11:15:37 +0000
Message-ID: <499612.rc2971396440@nixpkgs.nixlore.dev>
In-Reply-To: <499612.rc2971307937@nixpkgs.nixlore.dev>
References: <499612@nixpkgs.nixlore.dev> <499612.rc2971307937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499612#discussion_r2971396440
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/stirling-pdf-desktop.nix b/nixos/tests/stirling-pdf-desktop.nix
> @@ -0,0 +1,106 @@
> +{ lib, pkgs, ... }:
> +let
> +  port = 8080;
> +  server = "http://server:${toString port}";
> +in
> +{
> +  name = "stirling-pdf";

I would consider testing the server to mean directly testing it, not indirectly via the desktop.

Eg. Stirling PDF repo has playwright tests
