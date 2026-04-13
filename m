From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] parted: 3.6 -> 3.7
Date: Mon, 13 Apr 2026 14:43:32 +0000
Message-ID: <509452.rc3073764380@nixpkgs.nixlore.dev>
In-Reply-To: <509452.patch.d0625f347ee0@nixpkgs.nixlore.dev>
References: <509452@nixpkgs.nixlore.dev> <509452.patch.d0625f347ee0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509452#discussion_r3073764380
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/parted/package.nix b/pkgs/by-name/pa/parted/package.nix
> @@ -46,6 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
>    '';
>  
>    buildInputs = [
> +    pkg-config

Forgot to mention it but `pkg-config` doesn't need to be linked and should go into `nativeBuildInputs` instead.
