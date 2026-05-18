From: "r4v3n6101" <r4v3n6101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/telemt: init module
Date: Mon, 18 May 2026 11:06:52 +0000
Message-ID: <504272.rc3258385212@nixpkgs.nixlore.dev>
In-Reply-To: <504272.patch.7ce6cde54435@nixpkgs.nixlore.dev>
References: <504272@nixpkgs.nixlore.dev> <504272.patch.7ce6cde54435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504272#discussion_r3258385212
X-GitHub-Login: r4v3n6101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/telemt/package.nix b/pkgs/by-name/te/telemt/package.nix
> @@ -3,23 +3,34 @@
>    rustPlatform,
>    fetchFromGitHub,
>  }:
> -rustPlatform.buildRustPackage rec {
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "telemt";
> -  version = "3.3.28";

Don't update this please, the bot will catch upstream release automatically
