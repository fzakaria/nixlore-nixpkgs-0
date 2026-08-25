From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redis, valkey: migrate to runTest, simplify
Date: Tue, 25 Aug 2026 10:38:19 +0000
Message-ID: <555612.rc3852143904@nixpkgs.nixlore.dev>
In-Reply-To: <555612.rc3838217636@nixpkgs.nixlore.dev>
References: <555612@nixpkgs.nixlore.dev> <555612.rc3838217636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555612#discussion_r3852143904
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

afaik, nothing in nixpkgs consumes this passthru test, so changing it should be fine.
