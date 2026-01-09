From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ezquake: 3.6.3 -> 3.6.8
Date: Fri, 09 Jan 2026 16:57:18 +0000
Message-ID: <476391.rc2676922171@nixpkgs.nixlore.dev>
In-Reply-To: <476391.patch.8873e7c1a092@nixpkgs.nixlore.dev>
References: <476391@nixpkgs.nixlore.dev> <476391.patch.8873e7c1a092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476391#discussion_r2676922171
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ez/ezquake/package.nix b/pkgs/by-name/ez/ezquake/package.nix
> @@ -1,30 +1,31 @@
> [...]
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "ezquake";
>    version = "3.6.8";
>  
>    src = fetchFromGitHub {
>      owner = "QW-Group";
>      repo = "ezquake" + "-source";

Nit if you are already cleaning up (previously this was `pname + "-source"`):
```nix
    repo = "ezquake-source";
```
