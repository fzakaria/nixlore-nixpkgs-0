From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sshwifty: 0.4.8-beta-release -> 0.4.10-beta-release
Date: Mon, 07 Sep 2026 23:01:47 +0000
Message-ID: <559841.rc3953015977@nixpkgs.nixlore.dev>
In-Reply-To: <559841.patch.43cf524ec987@nixpkgs.nixlore.dev>
References: <559841@nixpkgs.nixlore.dev> <559841.patch.43cf524ec987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559841#discussion_r3953015977
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/sshwifty/package.nix b/pkgs/by-name/ss/sshwifty/package.nix
> @@ -9,15 +9,15 @@
>    nixosTests,
>    nix-update-script,
>  }:
> -buildGoModule (finalAttrs: {
> +buildGoLatestModule (finalAttrs: {

TIL, but it seems use of it in nixpkgs requires a justification https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/go/README.md#go-toolchainbuilder-upgrade-policy
