From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] various: move to by-name
Date: Thu, 21 Aug 2025 19:43:55 +0000
Message-ID: <435514.rc2291975195@nixpkgs.nixlore.dev>
In-Reply-To: <435514.rc2291481771@nixpkgs.nixlore.dev>
References: <435514@nixpkgs.nixlore.dev> <435514.rc2291481771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435514#discussion_r2291975195
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wavm/package.nix b/pkgs/by-name/wa/wavm/package.nix
> @@ -1,11 +1,11 @@
>  {
>    lib,
> -  llvmPackages,
> +  llvmPackages_12,

Don’t worry, I already dropped this package in my local stack 😅
