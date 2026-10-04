From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdbuspp,openvpn3: fix build with C++20
Date: Sun, 04 Oct 2026 19:38:57 +0000
Message-ID: <569341.rc4179026660@nixpkgs.nixlore.dev>
In-Reply-To: <569341.rc4178579470@nixpkgs.nixlore.dev>
References: <569341@nixpkgs.nixlore.dev> <569341.rc4178579470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569341#discussion_r4179026660
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gd/gdbuspp/package.nix b/pkgs/by-name/gd/gdbuspp/package.nix
> @@ -19,6 +20,20 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-LwEUNBQ7BUyoTm8tBgE4hwL7AbimCY/grQus8lWSI/M=";
>    };
>  
> +  patches = [
> +    (fetchpatch {

Updated. Thanks for the `fetchpatch2` tip.
