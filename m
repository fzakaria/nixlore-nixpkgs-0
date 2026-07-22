From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valkey: build python3Packages.valkey as test
Date: Wed, 22 Jul 2026 16:26:07 +0000
Message-ID: <544583.rc3631963310@nixpkgs.nixlore.dev>
In-Reply-To: <544583.patch.3efd951fdd39@nixpkgs.nixlore.dev>
References: <544583@nixpkgs.nixlore.dev> <544583.patch.3efd951fdd39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544583#discussion_r3631963310
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/valkey/package.nix b/pkgs/by-name/va/valkey/package.nix
> @@ -113,6 +114,7 @@ stdenv.mkDerivation (finalAttrs: {
>      tests = {
>        redis = nixosTests.redis;
>        unitTests = finalAttrs.finalPackage.overrideAttrs { doCheck = true; };
> +      py3-valkey = python3Packages.valkey;

```suggestion
      valkey-python = python3Packages.valkey;
```

Alternative
