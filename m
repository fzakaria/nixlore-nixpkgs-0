From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] zellijPlugins: add more plugins
Date: Wed, 27 May 2026 21:18:38 +0000
Message-ID: <524984.rc3313903866@nixpkgs.nixlore.dev>
In-Reply-To: <524984.rc3313691830@nixpkgs.nixlore.dev>
References: <524984@nixpkgs.nixlore.dev> <524984.rc3313691830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524984#discussion_r3313903866
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zellij/plugins/rust/playbooks.nix b/pkgs/by-name/ze/zellij/plugins/rust/playbooks.nix
> @@ -0,0 +1,37 @@
> +{
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +  pkgsBuildBuild,
> +}:
> +let

You are right, I am not sure why I wrote it that way
