From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redis, valkey: migrate to runTest, simplify
Date: Sun, 23 Aug 2026 13:48:57 +0000
Message-ID: <555612.rc3838661063@nixpkgs.nixlore.dev>
In-Reply-To: <555612.rc3838217636@nixpkgs.nixlore.dev>
References: <555612@nixpkgs.nixlore.dev> <555612.rc3838217636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555612#discussion_r3838661063
X-GitHub-Login: ethancedwards8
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

I left this to avoid breaking any downstream consumers... perhaps this is okay to leave?
