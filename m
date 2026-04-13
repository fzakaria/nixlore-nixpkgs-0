From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] parted: 3.6 -> 3.7
Date: Mon, 13 Apr 2026 12:49:22 +0000
Message-ID: <509452.rc3073076824@nixpkgs.nixlore.dev>
In-Reply-To: <509452.patch.d0625f347ee0@nixpkgs.nixlore.dev>
References: <509452@nixpkgs.nixlore.dev> <509452.patch.d0625f347ee0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509452#discussion_r3073076824
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/parted/package.nix b/pkgs/by-name/pa/parted/package.nix
> @@ -87,7 +79,8 @@ stdenv.mkDerivation (finalAttrs: {
>      homepage = "https://www.gnu.org/software/parted/";
>      license = lib.licenses.gpl3Plus;
>  
> -    maintainers = [
> +    maintainers = with lib.maintainers; [
> +      kybe236
>        # Add your name here!

I think that comment can be removed by now :)
