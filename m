From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nagstamon: 3.16.2 -> 3.18.2
Date: Sat, 04 Jul 2026 19:36:03 +0000
Message-ID: <537942.rc3523751921@nixpkgs.nixlore.dev>
In-Reply-To: <537942.patch.f6c3e9f7d186@nixpkgs.nixlore.dev>
References: <537942@nixpkgs.nixlore.dev> <537942.patch.f6c3e9f7d186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537942#discussion_r3523751921
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nagstamon/package.nix b/pkgs/by-name/na/nagstamon/package.nix
> @@ -7,14 +7,17 @@
> [...]
>    pname = "nagstamon";
> -  version = "3.16.2";
> +  version = "3.18.2";
>    pyproject = true;
>  
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +

```suggestion

```
Already enabled by default by `buildPythonApplication`.
