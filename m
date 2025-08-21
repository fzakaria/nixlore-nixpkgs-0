From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] various: move to by-name
Date: Thu, 21 Aug 2025 15:51:43 +0000
Message-ID: <435514.rc2291481771@nixpkgs.nixlore.dev>
In-Reply-To: <435514.patch.cc7d944ec69b@nixpkgs.nixlore.dev>
References: <435514@nixpkgs.nixlore.dev> <435514.patch.cc7d944ec69b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435514#discussion_r2291481771
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wavm/package.nix b/pkgs/by-name/wa/wavm/package.nix
> @@ -1,11 +1,11 @@
>  {
>    lib,
> -  llvmPackages,
> +  llvmPackages_12,

is from July 2021; will be dropped soon
