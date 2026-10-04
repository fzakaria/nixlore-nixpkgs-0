From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdbuspp,openvpn3: fix build with C++20
Date: Sun, 04 Oct 2026 17:16:29 +0000
Message-ID: <569341.rc4178579470@nixpkgs.nixlore.dev>
In-Reply-To: <569341.patch.9be9bf4874bb@nixpkgs.nixlore.dev>
References: <569341@nixpkgs.nixlore.dev> <569341.patch.9be9bf4874bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569341#discussion_r4178579470
X-GitHub-Login: JarvisCraft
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

The changes look good to me, but I suggest using `fetchpatch2` for both packages.
