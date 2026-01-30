From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] karakeep: 0.29.3 -> 0.30.0
Date: Fri, 30 Jan 2026 19:12:37 +0000
Message-ID: <480402.rc2747617770@nixpkgs.nixlore.dev>
In-Reply-To: <480402.patch.1dd58f278951@nixpkgs.nixlore.dev>
References: <480402@nixpkgs.nixlore.dev> <480402.patch.1dd58f278951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480402#discussion_r2747617770
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/karakeep/package.nix b/pkgs/by-name/ka/karakeep/package.nix
> @@ -150,7 +150,7 @@ stdenv.mkDerivation (finalAttrs: {
>          package = finalAttrs.finalPackage;
>          # remove hardcoded version if upstream syncs general version with cli
>          # version
> -        version = "0.27.1";
> +        version = "0.29.1";

We could use the tag [cli/v0.30.0](https://github.com/karakeep-app/karakeep/releases/tag/cli/v0.30.0).
