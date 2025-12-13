From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] segger-ozone: 3.38c -> 3.40b
Date: Sat, 13 Dec 2025 00:31:41 +0000
Message-ID: <446569.rc2615903177@nixpkgs.nixlore.dev>
In-Reply-To: <446569.patch.f1668c3ad6ab@nixpkgs.nixlore.dev>
References: <446569@nixpkgs.nixlore.dev> <446569.patch.f1668c3ad6ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446569#discussion_r2615903177
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/segger-ozone/package.nix b/pkgs/by-name/se/segger-ozone/package.nix
> @@ -12,13 +13,14 @@
> [...]
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "segger-ozone";
>    version =
>      {
> -      x86_64-linux = "3.38c";
> +      x86_64-linux = "3.40b";
>        i686-linux = "3.36";

Maybe we should just drop i686

Actually, does that even work now? I could imagein not.
