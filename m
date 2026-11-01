From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] various: fix darwin builds and unbreak (1/4)
Date: Sun, 01 Nov 2026 21:45:27 +0000
Message-ID: <581955.rc4437480267@nixpkgs.nixlore.dev>
In-Reply-To: <581955.patch.8bec9ea77202@nixpkgs.nixlore.dev>
References: <581955@nixpkgs.nixlore.dev> <581955.patch.8bec9ea77202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581955#discussion_r4437480267
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chrony/package.nix b/pkgs/by-name/ch/chrony/package.nix
> @@ -64,6 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
>      inherit (nixosTests) chrony chrony-ptp;
>    };
>  
> +  __darwinAllowLocalNetworking = true;

```suggestion
  __darwinAllowLocalNetworking = true;

```
