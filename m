From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.aws-neuronx: fix makeFlags passing with structuredAttrs
Date: Thu, 03 Dec 2026 22:09:37 +0000
Message-ID: <596895.rc4792237291@nixpkgs.nixlore.dev>
In-Reply-To: <596895.rc4792166323@nixpkgs.nixlore.dev>
References: <596895@nixpkgs.nixlore.dev> <596895.rc4792166323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596895#discussion_r4792237291
X-GitHub-Login: NickCao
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

Huh the email notification renders it properly, stupid github UI bug again

https://github.com/user-attachments/assets/f28c7b49-289a-4e15-8202-0a82299fa7d6
https://github.com/user-attachments/assets/43258a50-c1b0-4728-9b83-589755cd874f
