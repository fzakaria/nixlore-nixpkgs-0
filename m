From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libaom: 3.12.1 -> 3.15.0
Date: Mon, 25 May 2026 03:22:00 +0000
Message-ID: <521697.rc3295899184@nixpkgs.nixlore.dev>
In-Reply-To: <521697.patch.99db7938f54a@nixpkgs.nixlore.dev>
References: <521697@nixpkgs.nixlore.dev> <521697.patch.99db7938f54a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521697#discussion_r3295899184
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libaom/package.nix b/pkgs/by-name/li/libaom/package.nix
> @@ -23,11 +23,11 @@ let
>  in
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "libaom";
> -  version = "3.12.1";
> +  version = "3.14.0";

```suggestion
  version = "3.14.1";
```
