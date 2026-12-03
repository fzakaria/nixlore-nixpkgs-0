From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.aws-neuronx: fix makeFlags passing with structuredAttrs
Date: Thu, 03 Dec 2026 22:07:10 +0000
Message-ID: <596895.rc4792211270@nixpkgs.nixlore.dev>
In-Reply-To: <596895.rc4792166323@nixpkgs.nixlore.dev>
References: <596895@nixpkgs.nixlore.dev> <596895.rc4792166323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596895#discussion_r4792211270
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/aws-neuronx/default.nix b/pkgs/os-specific/linux/aws-neuronx/default.nix
> @@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
>    makeFlags = kernelModuleMakeFlags ++ [
>      "-C"
>      "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
> -    "M=$(PWD)"
> +    "M:=$(PWD)"

How do you mean
