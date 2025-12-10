From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drbd driver: 9.2.15 -> 9.2.16
Date: Wed, 10 Dec 2025 16:37:33 +0000
Message-ID: <466211.rc2607399593@nixpkgs.nixlore.dev>
In-Reply-To: <466211.patch.813525c7deda@nixpkgs.nixlore.dev>
References: <466211@nixpkgs.nixlore.dev> <466211.patch.813525c7deda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466211#discussion_r2607399593
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/drbd/driver.nix b/pkgs/os-specific/linux/drbd/driver.nix
> @@ -57,6 +57,5 @@ stdenv.mkDerivation (finalAttrs: {
>        DRBD is a software-based, shared-nothing, replicated storage solution
>        mirroring the content of block devices (hard disks, partitions, logical volumes, and so on) between hosts.
>      '';
> -    broken = kernel.kernelOlder "5.11" || kernel.kernelAtLeast "6.17";

```suggestion
    broken = kernel.kernelOlder "5.11";
```
