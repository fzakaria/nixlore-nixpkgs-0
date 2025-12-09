From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnet: modernize & make bashless
Date: Tue, 09 Dec 2025 16:31:52 +0000
Message-ID: <467210.rc2603420747@nixpkgs.nixlore.dev>
In-Reply-To: <467210.rc2597080821@nixpkgs.nixlore.dev>
References: <467210@nixpkgs.nixlore.dev> <467210.rc2597080821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467210#discussion_r2603420747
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

fixed by https://github.com/NixOS/nixpkgs/pull/469339
