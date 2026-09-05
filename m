From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-easy-search: init at 1.0.0
Date: Sat, 05 Sep 2026 13:24:23 +0000
Message-ID: <557152.rc3940749339@nixpkgs.nixlore.dev>
In-Reply-To: <557152.rc3877492622@nixpkgs.nixlore.dev>
References: <557152@nixpkgs.nixlore.dev> <557152.rc3877492622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557152#discussion_r3940749339
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-easy-search/package.nix b/pkgs/by-name/ni/nix-easy-search/package.nix
> @@ -0,0 +1,34 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +}:
> +
> +buildGoModule rec {

No its not fine.
