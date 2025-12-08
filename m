From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnet: modernize & make bashless
Date: Mon, 08 Dec 2025 05:18:34 +0000
Message-ID: <467210.rc2597080821@nixpkgs.nixlore.dev>
In-Reply-To: <467210.patch.2cc4c0f386ab@nixpkgs.nixlore.dev>
References: <467210@nixpkgs.nixlore.dev> <467210.patch.2cc4c0f386ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467210#discussion_r2597080821
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libnet/package.nix b/pkgs/by-name/li/libnet/package.nix
> @@ -18,12 +19,24 @@ stdenv.mkDerivation rec {
> [...]
>    };
>  
> +  strictDeps = true;
> +  enableParallelBuilding = true;
> +
> +  outputs = [
> +    "out"
> +    "lib"

```suggestion
    "dev"
```
