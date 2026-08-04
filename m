From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gnome2: drop package set
Date: Tue, 04 Aug 2026 17:20:33 +0000
Message-ID: <544888.rc3714718917@nixpkgs.nixlore.dev>
In-Reply-To: <544888.rc3714647811@nixpkgs.nixlore.dev>
References: <544888@nixpkgs.nixlore.dev> <544888.rc3714647811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544888#discussion_r3714718917
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/industrializer/package.nix b/pkgs/by-name/in/industrializer/package.nix
> @@ -41,8 +41,8 @@ stdenv.mkDerivation (finalAttrs: {
>    buildInputs = [
>      alsa-lib
>      audiofile
> -    gnome2.gtkglext
>      gtk2
> +    gtkglext

i missed that, thanks! dropped the dependecy.
