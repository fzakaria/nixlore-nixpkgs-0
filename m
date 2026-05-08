From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add podocarp/speedtest_exporter package and module
Date: Fri, 08 May 2026 05:49:43 +0000
Message-ID: <514624.rc3206559193@nixpkgs.nixlore.dev>
In-Reply-To: <514624.patch.6951377e1d8c@nixpkgs.nixlore.dev>
References: <514624@nixpkgs.nixlore.dev> <514624.patch.6951377e1d8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514624#discussion_r3206559193
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-speedtest-exporter/package.nix b/pkgs/by-name/pr/prometheus-speedtest-exporter/package.nix
> @@ -0,0 +1,28 @@
> +{
> +  buildGoModule,
> +  lib,
> +  fetchFromGitHub,
> +}:
> +
> +buildGoModule rec {

use the `finalAttrs` pattern here instead of the rec please.
