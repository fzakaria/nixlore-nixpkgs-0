From: "phlip9" <phlip9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sgx-psw: 2.27 -> 2.29; nixos/aesmd: update
Date: Thu, 11 Jun 2026 03:39:05 +0000
Message-ID: <524479.rc3393094966@nixpkgs.nixlore.dev>
In-Reply-To: <524479.patch.ccf6ab0bff54@nixpkgs.nixlore.dev>
References: <524479@nixpkgs.nixlore.dev> <524479.patch.ccf6ab0bff54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524479#discussion_r3393094966
X-GitHub-Login: phlip9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sgx/psw/default.nix b/pkgs/os-specific/linux/sgx/psw/default.nix
> @@ -20,15 +20,15 @@
>  stdenv.mkDerivation rec {

nixpkgs is migrating from `stdenv.mkDerivation rec { .. }`  to `stdenv.mkDerivation (finalAttrs: { .. })`.

You can pick up the correct changes for that also in my PR
