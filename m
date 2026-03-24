From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/home-assistant: add themes support
Date: Tue, 24 Mar 2026 21:55:17 +0000
Message-ID: <441878.rc2984492162@nixpkgs.nixlore.dev>
In-Reply-To: <441878.rc2508251502@nixpkgs.nixlore.dev>
References: <441878@nixpkgs.nixlore.dev> <441878.rc2508251502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441878#discussion_r2984492162
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-themes/material-you-theme/package.nix b/pkgs/servers/home-assistant/custom-themes/material-you-theme/package.nix
> @@ -0,0 +1,36 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +}:
> +
> +stdenv.mkDerivation rec {

We want all things built from source if at all possible. So a standard builder is difficult to do, same as lovelace modules.
