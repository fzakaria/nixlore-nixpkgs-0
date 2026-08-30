From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] various: gnome-circle 2026-08-29 updates
Date: Sun, 30 Aug 2026 11:27:01 +0000
Message-ID: <557740.rc3889232575@nixpkgs.nixlore.dev>
In-Reply-To: <557740.rc3887838047@nixpkgs.nixlore.dev>
References: <557740@nixpkgs.nixlore.dev> <557740.rc3887838047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557740#discussion_r3889232575
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keypunch/package.nix b/pkgs/by-name/ke/keypunch/package.nix
> @@ -54,6 +54,8 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    buildInputs = [ libadwaita ];
>  
> +  mesonBuildType = "release";

1. Yea...
2. It's been broken for quite some time and already present on unstable and stable. Therefor not in the update commit. Seems to have been added with  [`e02a60f`](https://github.com/bragefuglseth/keypunch/commit/e02a60fda70e65deed2805c4f2abd2b485e92e92). 
3. I guess linking https://github.com/bragefuglseth/keypunch/blob/b88ef1f533b32450f86da6aa64e4fb44917ef1c4/meson.build#L19-L21 can't hurt.
4. Sure.
