From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gnome2: drop package set
Date: Tue, 04 Aug 2026 17:10:07 +0000
Message-ID: <544888.rc3714647811@nixpkgs.nixlore.dev>
In-Reply-To: <544888.patch.7796168a3c61@nixpkgs.nixlore.dev>
References: <544888@nixpkgs.nixlore.dev> <544888.patch.7796168a3c61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544888#discussion_r3714647811
X-GitHub-Login: theCapypara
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

gtkglext is optional: 

> Optional:
> gtkglext-1.0 version 1.0 or higher (apt-get install libgtkglext1-dev) - required for visualization
