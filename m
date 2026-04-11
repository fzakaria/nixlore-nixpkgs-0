From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surf: fix build and force use of X11
Date: Sat, 11 Apr 2026 12:47:50 +0000
Message-ID: <508345.rc3068013320@nixpkgs.nixlore.dev>
In-Reply-To: <508345.patch.30bf82ff5abf@nixpkgs.nixlore.dev>
References: <508345@nixpkgs.nixlore.dev> <508345.patch.30bf82ff5abf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508345#discussion_r3068013320
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surf/package.nix b/pkgs/by-name/su/surf/package.nix
> @@ -20,16 +19,15 @@
>    gst_all_1,
>    patches ? null,
>  }:
> -
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation {
>    pname = "surf";
>    version = "2.1";

```suggestion
  version = "2.1-unstable-2025-04-19";
```
