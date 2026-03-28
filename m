From: "C0BECTb" <C0BECTb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/telemt: init module
Date: Sat, 28 Mar 2026 17:13:54 +0000
Message-ID: <504272.rc3005064315@nixpkgs.nixlore.dev>
In-Reply-To: <504272.rc3003914504@nixpkgs.nixlore.dev>
References: <504272@nixpkgs.nixlore.dev> <504272.rc3003914504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504272#discussion_r3005064315
X-GitHub-Login: C0BECTb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/telemt/package.nix b/pkgs/by-name/te/telemt/package.nix
> @@ -3,23 +3,33 @@
>    rustPlatform,
>    fetchFromGitHub,
>  }:
> -rustPlatform.buildRustPackage rec {
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "telemt";
> -  version = "3.3.28";

Rebased without version bump.
