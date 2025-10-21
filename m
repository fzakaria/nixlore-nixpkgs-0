From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brltty: add pkg-config for build (fix crosscompilation)
Date: Tue, 21 Oct 2025 14:36:18 +0000
Message-ID: <452240.rc2448596983@nixpkgs.nixlore.dev>
In-Reply-To: <452240.patch.b80bd9544df7@nixpkgs.nixlore.dev>
References: <452240@nixpkgs.nixlore.dev> <452240.patch.b80bd9544df7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452240#discussion_r2448596983
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brltty/package.nix b/pkgs/by-name/br/brltty/package.nix
> @@ -29,6 +29,7 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-MoDYjHU6aJY9e5cgjm9InOEDGCs+jvlEurMWg9wo4RY=";
>    };
>  
> +  depsBuildBuild = [ pkg-config ];
>    nativeBuildInputs = [
>      pkg-config

```suggestion
```
Should we do this?
