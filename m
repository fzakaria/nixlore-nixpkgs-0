From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stats: fix app bundle signing; 2.12.7 -> 3.0.3
Date: Tue, 16 Jun 2026 17:42:55 +0000
Message-ID: <529479.rc3422816775@nixpkgs.nixlore.dev>
In-Reply-To: <529479.patch.fc4dd33f627b@nixpkgs.nixlore.dev>
References: <529479@nixpkgs.nixlore.dev> <529479.patch.fc4dd33f627b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529479#discussion_r3422816775
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stats/package.nix b/pkgs/by-name/st/stats/package.nix
> @@ -67,21 +68,21 @@ let
>  in
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "stats";
> -  version = "2.12.7";
> +  version = "3.0.3";

```suggestion
  version = "3.0.3";
  
  __structuredAttrs = true;
  strictDeps = true;
```
We're trying to spread those safety guards as much as possible.
