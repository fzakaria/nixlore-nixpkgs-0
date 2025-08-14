From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntfs3g: use external FUSE, set meta.mainProgram
Date: Thu, 14 Aug 2025 12:09:47 +0000
Message-ID: <433527.rc2276450154@nixpkgs.nixlore.dev>
In-Reply-To: <433527.rc2275655289@nixpkgs.nixlore.dev>
References: <433527@nixpkgs.nixlore.dev> <433527.rc2275655289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433527#discussion_r2276450154
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nt/ntfs3g/package.nix b/pkgs/by-name/nt/ntfs3g/package.nix
> @@ -68,6 +72,7 @@ stdenv.mkDerivation rec {
>      "--enable-extras"
>      "--with-mount-helper=${mount}/bin/mount"
>      "--with-umount-helper=${mount}/bin/umount"
> +    "--with-fuse=external"

Yep, it should. Thanks for clarifying.
