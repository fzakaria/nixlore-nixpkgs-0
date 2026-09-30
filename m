From: "jalaziz" <jalaziz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-mockery{,_2}: use buildGo127Module
Date: Wed, 30 Sep 2026 03:14:19 +0000
Message-ID: <565040.rc4140473080@nixpkgs.nixlore.dev>
In-Reply-To: <565040.rc4103336573@nixpkgs.nixlore.dev>
References: <565040@nixpkgs.nixlore.dev> <565040.rc4103336573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565040#discussion_r4140473080
X-GitHub-Login: jalaziz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-mockery_2/package.nix b/pkgs/by-name/go/go-mockery_2/package.nix
> @@ -1,14 +1,17 @@
> [...]
>    gotestsum,
> -  getent,
> +  lib,
> +  versionCheckHook,
>  }:
>  
> -buildGoModule (finalAttrs: {
> +buildGo127Module (finalAttrs: {

@06kellyjac please let me know if my explanation makes sense or if you have any more questions.
