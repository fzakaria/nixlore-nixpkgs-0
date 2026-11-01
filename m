From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nebula: 1.11.2 -> 1.12.0
Date: Sun, 01 Nov 2026 12:55:37 +0000
Message-ID: <581734.rc4435708718@nixpkgs.nixlore.dev>
In-Reply-To: <581734.patch.c164e7944348@nixpkgs.nixlore.dev>
References: <581734@nixpkgs.nixlore.dev> <581734.patch.c164e7944348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581734#discussion_r4435708718
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nebula/package.nix b/pkgs/by-name/ne/nebula/package.nix
> @@ -1,23 +1,23 @@
> [...]
> +  buildGoLatestModule,
>    fetchFromGitHub,
>    nixosTests,
>    withPkcs11 ? true,
>  }:
>  
> -buildGoModule (finalAttrs: {
> +buildGoLatestModule (finalAttrs: {

```suggestion
buildGo127Module (finalAttrs: {
```

I would like to go with the 127 variant here. Reason being that i think we should revert to `buildGoModule` once that is on 1.27. And that should make that clearer.
