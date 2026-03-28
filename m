From: "r4v3n6101" <r4v3n6101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/telemt: init module
Date: Sat, 28 Mar 2026 01:45:51 +0000
Message-ID: <504272.rc3003914504@nixpkgs.nixlore.dev>
In-Reply-To: <504272.patch.7ce6cde54435@nixpkgs.nixlore.dev>
References: <504272@nixpkgs.nixlore.dev> <504272.patch.7ce6cde54435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504272#discussion_r3003914504
X-GitHub-Login: r4v3n6101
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

Let's not change it manually. It should be updated in the separate PR.
