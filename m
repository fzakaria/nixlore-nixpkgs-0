From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] qt5: facelift
Date: Fri, 06 Feb 2026 13:30:09 +0000
Message-ID: <487372.rc2774168865@nixpkgs.nixlore.dev>
In-Reply-To: <487372.patch.ed823ab51e4c@nixpkgs.nixlore.dev>
References: <487372@nixpkgs.nixlore.dev> <487372.patch.ed823ab51e4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487372#discussion_r2774168865
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.15/default.nix b/pkgs/development/libraries/qt-5/5.15/default.nix
> @@ -236,6 +230,18 @@ let
>        ./qtwebkit.patch
>        ./qtwebkit-icu68.patch
>        ./qtwebkit-cstdint.patch
> +      (fetchpatch {
> +        url = "https://src.fedoraproject.org/rpms/qt5-qtwebkit/raw/84f3c61c46bce99bfbd70d8c202e022d62f2ea9a/f/qtwebkit-icu76.patch";
> +        sha256 = "sha256-Z+ot7R5Dy+F08FbcXzN4MB2ttxLg0I0P8uVErpbFiu4=";

```suggestion
        hash = "sha256-Z+ot7R5Dy+F08FbcXzN4MB2ttxLg0I0P8uVErpbFiu4=";
```
