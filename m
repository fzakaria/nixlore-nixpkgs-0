From: "chessai-ar" <chessai-ar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: add utils to manipulate efi variables
Date: Sat, 30 May 2026 16:45:23 +0000
Message-ID: <456099.rc3329023717@nixpkgs.nixlore.dev>
In-Reply-To: <456099.patch.956eb0479ae8@nixpkgs.nixlore.dev>
References: <456099@nixpkgs.nixlore.dev> <456099.patch.956eb0479ae8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456099#discussion_r3329023717
X-GitHub-Login: chessai-ar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixos-test-driver/efivars.nix b/nixos/tests/nixos-test-driver/efivars.nix
> @@ -0,0 +1,95 @@
> +{ pkgs, lib, ... }:

a couple of test ideas

- nit: no `dump_efi_vars()` test (i know it's a thin wrapper but in python i try to make sure every function is called so i can be sure it doesn't have some kind of typo or subtle broken thing)
- no test of error paths run into by `_assert_stopped`
