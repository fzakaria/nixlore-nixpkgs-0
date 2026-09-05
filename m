From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icon-library: 0.0.19 -> 0.0.22
Date: Sat, 05 Sep 2026 21:16:31 +0000
Message-ID: <500055.rc3942080589@nixpkgs.nixlore.dev>
In-Reply-To: <500055.patch.ed34526e265e@nixpkgs.nixlore.dev>
References: <500055@nixpkgs.nixlore.dev> <500055.patch.ed34526e265e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500055#discussion_r3942080589
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ic/icon-library/package.nix b/pkgs/by-name/ic/icon-library/package.nix
> @@ -42,6 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
>      ninja
>      pkg-config
>      rustc
> +    rustPlatform.cargoSetupHook

Same

```suggestion
```
