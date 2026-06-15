From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libfaketime: modernize
Date: Mon, 15 Jun 2026 01:44:59 +0000
Message-ID: <531182.rc3410648998@nixpkgs.nixlore.dev>
In-Reply-To: <531182.patch.e1b1a2cdccc9@nixpkgs.nixlore.dev>
References: <531182@nixpkgs.nixlore.dev> <531182.patch.e1b1a2cdccc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531182#discussion_r3410648998
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libfaketime/package.nix b/pkgs/by-name/li/libfaketime/package.nix
> @@ -72,6 +78,8 @@ stdenv.mkDerivation (finalAttrs: {
>    doCheck = true;
>  
>    __structuredAttrs = true;
> +  structDeps = true;

Ah damn it, a typo
