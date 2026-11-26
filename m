From: "Quipyowert2" <Quipyowert2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freedroid: 1.2.1 -> 1.9.1
Date: Thu, 26 Nov 2026 00:16:46 +0000
Message-ID: <574722.rc4702435854@nixpkgs.nixlore.dev>
In-Reply-To: <574722.rc4559448128@nixpkgs.nixlore.dev>
References: <574722@nixpkgs.nixlore.dev> <574722.rc4559448128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574722#discussion_r4702435854
X-GitHub-Login: Quipyowert2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freedroid/package.nix b/pkgs/by-name/fr/freedroid/package.nix
> @@ -18,35 +18,32 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "ReinhardPrix";
>      repo = "FreedroidClassic";
> -    rev = "release-${version}";
> -    sha256 = "027wns25nyyc8afyhyp5a8wn13x9nlzmnqzqyyma1055xjy5imis";
> +    rev = "freedroid-${version}-sdl2-port";
> +    sha256 = "sha256-4w4d0hJEEZItLZLaujrFDgPDYSZxKz9tkE1S95dnkh8=";

Thanks, I have applied this change. Sorry for the late reply.
