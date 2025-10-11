From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freecad: dependencies cleanup
Date: Sat, 11 Oct 2025 21:10:29 +0000
Message-ID: <451074.rc2423134041@nixpkgs.nixlore.dev>
In-Reply-To: <451074.patch.ca122e0bb57b@nixpkgs.nixlore.dev>
References: <451074@nixpkgs.nixlore.dev> <451074.patch.ca122e0bb57b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451074#discussion_r2423134041
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/coin3d/package.nix b/pkgs/by-name/co/coin3d/package.nix
> @@ -11,13 +11,13 @@
> [...]
> +  version = "4.0.6";
>  
>    src = fetchFromGitHub {
>      owner = "coin3d";
>      repo = "coin";
>      rev = "v${finalAttrs.version}";
> -    hash = "sha256-2lfy33Qx0AjKDfwwRn7hjaz7mPQsr7MRB9v75qshGjM=";
> +    hash = "sha256-XBkb8CbfAXBwOO9JkExpsy8HxtbZo3/fnU6cReuSETI=";

(remember the cmake cleanup discussed in https://github.com/NixOS/nixpkgs/pull/450722)
