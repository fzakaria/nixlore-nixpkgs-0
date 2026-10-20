From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pike: 8.0.2042 -> 9.0.16 (and drop pcre)
Date: Tue, 20 Oct 2026 18:22:08 +0000
Message-ID: <547363.rc4328632863@nixpkgs.nixlore.dev>
In-Reply-To: <547363.patch.e4c264c07c49@nixpkgs.nixlore.dev>
References: <547363@nixpkgs.nixlore.dev> <547363.patch.e4c264c07c49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547363#discussion_r4328632863
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pike/package.nix b/pkgs/by-name/pi/pike/package.nix
> @@ -120,13 +120,13 @@ let
>  in
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "pike";
> -  version = "8.0.2042";
> +  version = "9.0.13";

```suggestion
  version = "9.0.13-unstable-2026-09-23";
```
