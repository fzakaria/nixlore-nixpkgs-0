From: "vunnyso" <vunnyso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 10.0.2 -> 10.1.0
Date: Fri, 08 Aug 2025 13:18:20 +0000
Message-ID: <428258.rc2262957285@nixpkgs.nixlore.dev>
In-Reply-To: <428258.patch.f350386dcb7e@nixpkgs.nixlore.dev>
References: <428258@nixpkgs.nixlore.dev> <428258.patch.f350386dcb7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428258#discussion_r2262957285
X-GitHub-Login: vunnyso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -146,11 +146,11 @@ stdenv.mkDerivation (finalAttrs: {
>      + lib.optionalString nixosTestRunner "-for-vm-tests"
>      + lib.optionalString toolsOnly "-utils"
>      + lib.optionalString userOnly "-user";
> -  version = "10.0.3";
> +  version = "10.1.0-rc1";

Newer Qemu tag is now available https://github.com/qemu/qemu/releases/tag/v10.1.0-rc2
