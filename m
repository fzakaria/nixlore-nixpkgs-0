From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] refind: install man pages
Date: Mon, 01 Sep 2025 11:30:08 +0000
Message-ID: <439147.rc2313699905@nixpkgs.nixlore.dev>
In-Reply-To: <439147.patch.dd7ee73d7a4a@nixpkgs.nixlore.dev>
References: <439147@nixpkgs.nixlore.dev> <439147.patch.dd7ee73d7a4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439147#discussion_r2313699905
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/refind/package.nix b/pkgs/by-name/re/refind/package.nix
> @@ -89,6 +94,7 @@ stdenv.mkDerivation rec {
>      install -d $out/share/refind/icons/
>      install -d $out/share/refind/images/
>      install -d $out/share/refind/keys/
> +    install -d $man/share/man/man8

```suggestion
```
