From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meowhttp: init at 1.0
Date: Wed, 22 Oct 2025 22:07:42 +0000
Message-ID: <450762.rc2453459379@nixpkgs.nixlore.dev>
In-Reply-To: <450762.patch.28400df3e934@nixpkgs.nixlore.dev>
References: <450762@nixpkgs.nixlore.dev> <450762.patch.28400df3e934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450762#discussion_r2453459379
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meowhttp/package.nix b/pkgs/by-name/me/meowhttp/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  stdenv,
> +  lib,
> +  cmake,
> +  openssl,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  name = "meowhttp";

```suggestion
  pname = "meowhttp";
```
