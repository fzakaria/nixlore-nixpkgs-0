From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noto-fonts-monochrome-emoji: use installFonts, rootDir
Date: Fri, 15 May 2026 04:56:02 +0000
Message-ID: <513776.rc3245982948@nixpkgs.nixlore.dev>
In-Reply-To: <513776.patch.3dbe27922b7b@nixpkgs.nixlore.dev>
References: <513776@nixpkgs.nixlore.dev> <513776.patch.3dbe27922b7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513776#discussion_r3245982948
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noto-fonts-monochrome-emoji/package.nix b/pkgs/by-name/no/noto-fonts-monochrome-emoji/package.nix
> @@ -17,13 +18,12 @@ stdenvNoCC.mkDerivation {
>      sparseCheckout = [ "ofl/notoemoji" ];

while we're here we could consider switching from sparseCheckout+sourceRoot to rootDir.
