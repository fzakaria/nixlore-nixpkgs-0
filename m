From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diopser: fix version
Date: Wed, 29 Jul 2026 10:20:29 +0000
Message-ID: <546922.rc3673228322@nixpkgs.nixlore.dev>
In-Reply-To: <546922.patch.b107850d50d2@nixpkgs.nixlore.dev>
References: <546922@nixpkgs.nixlore.dev> <546922.patch.b107850d50d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546922#discussion_r3673228322
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/diopser/package.nix b/pkgs/by-name/di/diopser/package.nix
> @@ -41,7 +41,7 @@ let
>  in
>  stdenv.mkDerivation {
>    pname = "diopser";
> -  version = "unstable-2021-5-13";
> +  version = "0-unstable-2021-4-13";

```suggestion
  version = "0-unstable-2021-04-13";
```
