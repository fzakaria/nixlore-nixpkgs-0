From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/telemt: init module
Date: Sun, 19 Jul 2026 23:15:12 +0000
Message-ID: <504272.rc3611544855@nixpkgs.nixlore.dev>
In-Reply-To: <504272.rc3258385212@nixpkgs.nixlore.dev>
References: <504272@nixpkgs.nixlore.dev> <504272.rc3258385212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504272#discussion_r3611544855
X-GitHub-Login: SuperSandro2000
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

It will do, but it is also not a big deal.

What is a big deal on the other hand is that we have a newer version on master already. Please rebase and that should drop this commit.
