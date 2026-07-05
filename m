From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nanoboyadvance: 1.8.2 -> 1.8.3
Date: Sun, 05 Jul 2026 07:59:13 +0000
Message-ID: <538223.rc3524511952@nixpkgs.nixlore.dev>
In-Reply-To: <538223.patch.334f97463d98@nixpkgs.nixlore.dev>
References: <538223@nixpkgs.nixlore.dev> <538223.patch.334f97463d98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538223#discussion_r3524511952
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nanoboyadvance/package.nix b/pkgs/by-name/na/nanoboyadvance/package.nix
> @@ -63,17 +77,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      mkdir "$out/bin"
>      ln -s "$out/Applications/NanoBoyAdvance.app/Contents/MacOS/NanoBoyAdvance" "$out/bin/NanoBoyAdvance"
>    '';
>  
>    meta = {
>      description = "Cycle-accurate Nintendo Game Boy Advance emulator";
> -    homepage = "https://github.com/nba-emu/NanoBoyAdvance";
> +    homepage = "https://codeberg.org/nba-emu/NanoBoyAdvance";

the homepage is https://nanoboyadvance.eu/
