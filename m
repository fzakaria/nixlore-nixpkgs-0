From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nanomq:_0.24.11_=E2=86=92_0.25.6?=
Date: Thu, 23 Apr 2026 10:04:40 +0000
Message-ID: <512491.rc3129965766@nixpkgs.nixlore.dev>
In-Reply-To: <512491.patch.e8b134bbd4cf@nixpkgs.nixlore.dev>
References: <512491@nixpkgs.nixlore.dev> <512491.patch.e8b134bbd4cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512491#discussion_r3129965766
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nanomq/package.nix b/pkgs/by-name/na/nanomq/package.nix
> @@ -135,9 +135,5 @@ stdenv.mkDerivation (finalAttrs: {
>      license = lib.licenses.mit;
>      maintainers = with lib.maintainers; [ sikmir ];
>      platforms = lib.platforms.unix;
> -    knownVulnerabilities = [

Both issues still seems to exist according to the GHSAs, am I missing something?

https://github.com/nanomq/nanomq/security/advisories/GHSA-qv5f-c6v2-2f8h
https://github.com/nanomq/nanomq/security/advisories/GHSA-v57q-w88m-424r
