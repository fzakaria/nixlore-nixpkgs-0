From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmsx: patch view operator for gcc14+
Date: Sat, 13 Sep 2025 10:11:47 +0000
Message-ID: <442333.rc2346313575@nixpkgs.nixlore.dev>
In-Reply-To: <442333.rc2346300938@nixpkgs.nixlore.dev>
References: <442333@nixpkgs.nixlore.dev> <442333.rc2346300938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442333#discussion_r2346313575
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openmsx/package.nix b/pkgs/by-name/op/openmsx/package.nix
> @@ -32,6 +33,14 @@ stdenv.mkDerivation (finalAttrs: {
>      fetchSubmodules = true;
>    };
>  
> +  patches = [
> +    (fetchpatch {

no worries
