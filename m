From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openssh_{hpn,gssapi}: 10.0p2 -> 10.1p1
Date: Thu, 09 Oct 2025 12:35:21 +0000
Message-ID: <450199.rc2416648387@nixpkgs.nixlore.dev>
In-Reply-To: <450199.patch.02f2e3e5a39d@nixpkgs.nixlore.dev>
References: <450199@nixpkgs.nixlore.dev> <450199.patch.02f2e3e5a39d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450199#discussion_r2416648387
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/default.nix b/pkgs/tools/networking/openssh/default.nix
> @@ -93,21 +82,21 @@ in
> [...]
>      extraPatches = [
>        ./ssh-keysign-8.5.patch
>  
>        (fetchpatch {
>          name = "openssh-gssapi.patch";
> -        url = "https://salsa.debian.org/ssh-team/openssh/raw/debian/1%2510.0p1-1/debian/patches/gssapi.patch";
> -        hash = "sha256-7Q27tvtCY3b9evC3lbqEz4u7v5DcerjWZfhh8azIAQo=";
> +        url = "https://salsa.debian.org/ssh-team/openssh/raw/debian/1%25${version}-2/debian/patches/gssapi.patch";

The `-2` there looks mighty specific to this version. Is this a false sharing like `pname` is most times?
