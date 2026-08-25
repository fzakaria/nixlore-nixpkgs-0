From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redis, valkey: migrate to runTest, simplify
Date: Tue, 25 Aug 2026 13:09:58 +0000
Message-ID: <555612.rc3853274466@nixpkgs.nixlore.dev>
In-Reply-To: <555612.rc3838217636@nixpkgs.nixlore.dev>
References: <555612@nixpkgs.nixlore.dev> <555612.rc3838217636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555612#discussion_r3853274466
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/valkey/package.nix b/pkgs/by-name/va/valkey/package.nix
> @@ -112,7 +112,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    passthru = {
>      tests = {
> -      redis = nixosTests.redis;
> +      redis = nixosTests.valkey;

Normally passthru tests get enumerated, see ofborg for example. Either way is fine with me tho, these are just cosmetic nits.
