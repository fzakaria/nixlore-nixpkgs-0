From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcv-rack: fix 404 on fix-segfault-on-linux.patch
Date: Thu, 18 Jun 2026 15:10:40 +0000
Message-ID: <526617.rc3436892563@nixpkgs.nixlore.dev>
In-Reply-To: <526617.rc3436746843@nixpkgs.nixlore.dev>
References: <526617@nixpkgs.nixlore.dev> <526617.rc3436746843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526617#discussion_r3436892563
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vc/vcv-rack/package.nix b/pkgs/by-name/vc/vcv-rack/package.nix
> @@ -171,7 +171,7 @@ stdenv.mkDerivation (finalAttrs: {
>    ++ lib.optionals stdenv.hostPlatform.isLinux [
>      (fetchpatch {
>        name = "fix-segfault-on-linux.patch";
> -      url = "https://github.com/VCVRack/Rack/pull/1944.patch";
> +      url = "https://github.com/VCVRack/Rack/commit/9f0eb9a0da8e9d6f1729f823555fdac2135214f0.patch";

Attaching the patch here in case it gets gc'd

[9f0eb9a0da8e9d6f1729f823555fdac2135214f0.patch](https://github.com/user-attachments/files/29100132/9f0eb9a0da8e9d6f1729f823555fdac2135214f0.patch)
