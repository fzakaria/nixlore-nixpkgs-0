From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gfsubsets: 2024.9.25 -> 2025.11.4
Date: Sat, 06 Dec 2025 23:24:19 +0000
Message-ID: <459246.rc2595656317@nixpkgs.nixlore.dev>
In-Reply-To: <459246.rc2595414681@nixpkgs.nixlore.dev>
References: <459246@nixpkgs.nixlore.dev> <459246.rc2595414681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459246#discussion_r2595656317
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gfsubsets/default.nix b/pkgs/development/python-modules/gfsubsets/default.nix
> @@ -11,12 +11,12 @@
>  
>  buildPythonPackage rec {
>    pname = "gfsubsets";
> -  version = "2024.9.25";
> +  version = "2025.11.4";
>    gitTag = "v2024.02.05";

```suggestion
  gitTag = "v${version}";
```
or use that directly in `meta.changelog`.
