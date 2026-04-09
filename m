From: "Uzlkav" <Uzlkav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add grove, tick, pike-md, and wen packages
Date: Thu, 09 Apr 2026 19:08:48 +0000
Message-ID: <507161.rc3060100517@nixpkgs.nixlore.dev>
In-Reply-To: <507161.patch.3058087dad02@nixpkgs.nixlore.dev>
References: <507161@nixpkgs.nixlore.dev> <507161.patch.3058087dad02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507161#discussion_r3060100517
X-GitHub-Login: Uzlkav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grove/package.nix b/pkgs/by-name/gr/grove/package.nix
> @@ -0,0 +1,56 @@
> +{
> +  lib,
> +  buildGoModule,
> +  buildNpmPackage,
> +  fetchFromGitHub,
> +}:
> +let
> +  version = "0.13.0";

Also, I'm fairly sure this should be under the `buildGoModule{}` block
