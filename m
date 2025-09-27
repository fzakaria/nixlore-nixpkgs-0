From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/53] treewide: remove stringy licenses
Date: Sat, 27 Sep 2025 13:12:07 +0000
Message-ID: <439982.rc2384162608@nixpkgs.nixlore.dev>
In-Reply-To: <439982.patch.55406d35ab5a@nixpkgs.nixlore.dev>
References: <439982@nixpkgs.nixlore.dev> <439982.patch.55406d35ab5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439982#discussion_r2384162608
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpage/package.nix b/pkgs/by-name/mp/mpage/package.nix
> @@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
>        ISO 8859.1 to print 8-bit characters.
>      '';
>  
> -    license = "liberal"; # a non-copyleft license, see `Copyright' file
> +    license = lib.licenses.gpl2Plus;

Source? I see the following:

```
     Permission is granted to anyone to make or distribute verbatim
     copies of this document as received, in any medium, provided
     that this copyright notice is preserved, and that the
     distributor grants the recipient permission for further
     redistribution as permitted by this notice.
```
