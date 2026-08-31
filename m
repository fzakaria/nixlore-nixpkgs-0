From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vampire: 5.0.1 -> 5.1.0
Date: Mon, 31 Aug 2026 19:17:47 +0000
Message-ID: <553227.rc3897596099@nixpkgs.nixlore.dev>
In-Reply-To: <553227.patch.f86f140f62d0@nixpkgs.nixlore.dev>
References: <553227@nixpkgs.nixlore.dev> <553227.patch.f86f140f62d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553227#discussion_r3897596099
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vampire/package.nix b/pkgs/by-name/va/vampire/package.nix
> @@ -13,34 +13,55 @@
> [...]
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "vampire";
> -  version = "5.0.1";
> +  version = "5.1.0";
> +
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +  enableParallelBuilding = true;

```suggestion
```
Default when cmake is used
