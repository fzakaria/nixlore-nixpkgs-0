From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlp: modernize
Date: Fri, 28 Aug 2026 13:21:59 +0000
Message-ID: <557241.rc3880915272@nixpkgs.nixlore.dev>
In-Reply-To: <557241.patch.100bea1741c6@nixpkgs.nixlore.dev>
References: <557241@nixpkgs.nixlore.dev> <557241.patch.100bea1741c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557241#discussion_r3880915272
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tlp/default.nix b/pkgs/tools/misc/tlp/default.nix
> @@ -28,14 +28,14 @@
>    networkmanager,
>    tlp-pd,
>  }:
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "tlp";
>    version = "1.10.2";

```suggestion

  strictDeps = true;
  __structuredAttrs = true;

```
Might not hurt while you're here.
