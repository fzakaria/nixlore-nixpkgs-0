From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freedroid: 1.2.1 -> 1.9.1
Date: Fri, 13 Nov 2026 03:51:08 +0000
Message-ID: <574722.rc4559448128@nixpkgs.nixlore.dev>
In-Reply-To: <574722.patch.ce5d7b1fb0d9@nixpkgs.nixlore.dev>
References: <574722@nixpkgs.nixlore.dev> <574722.patch.ce5d7b1fb0d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574722#discussion_r4559448128
X-GitHub-Login: keenanweaver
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

```suggestion
    tag = "freedroid-${version}-sdl2-port";
    hash = "sha256-4w4d0hJEEZItLZLaujrFDgPDYSZxKz9tkE1S95dnkh8=";
```
