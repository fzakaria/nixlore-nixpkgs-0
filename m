From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starpls: 0.1.21 -> 0.1.21 built from source
Date: Wed, 30 Jul 2025 23:34:16 +0000
Message-ID: <429706.rc2244055657@nixpkgs.nixlore.dev>
In-Reply-To: <429706.patch.3779d87a6102@nixpkgs.nixlore.dev>
References: <429706@nixpkgs.nixlore.dev> <429706.patch.3779d87a6102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429706#discussion_r2244055657
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/starpls/package.nix b/pkgs/by-name/st/starpls/package.nix
> @@ -1,57 +1,49 @@
> [...]
> -}:
> -
> -let
> -  manifest = lib.importJSON ./manifest.json;
> +  fetchFromGitHub,
> +  protobuf,
> +}: let
> +  commit = "db21acd3cb24893315dd601484c7d40689589e9a";

This is the most recent commit but I couldn't tell if there was a different version on the main repository.
I've kept it to the same but added the commit specifier.
