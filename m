From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbeans: 28 -> 29
Date: Tue, 24 Feb 2026 21:05:28 +0000
Message-ID: <493499.rc2849540544@nixpkgs.nixlore.dev>
In-Reply-To: <493499.patch.a38d0dc8bd2b@nixpkgs.nixlore.dev>
References: <493499@nixpkgs.nixlore.dev> <493499.patch.a38d0dc8bd2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493499#discussion_r2849540544
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netbeans/package.nix b/pkgs/by-name/ne/netbeans/package.nix
> @@ -57,7 +57,7 @@ stdenv.mkDerivation {
>      # Extract pngs from the Apple icon image and create
>      # the missing ones from the 1024x1024 image.
>      icns2png --extract $out/netbeans/nb/netbeans.icns
> -    for size in 16 24 32 48 64 128 256 512 1024; do
> +    for size in 16 24 32 48 64 129 256 512 1024; do

This change does not seem right
