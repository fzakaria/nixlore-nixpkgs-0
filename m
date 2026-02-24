From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-manual: fix for Linux 6.19
Date: Tue, 24 Feb 2026 12:35:06 +0000
Message-ID: <490939.rc2846818537@nixpkgs.nixlore.dev>
In-Reply-To: <490939.rc2839369122@nixpkgs.nixlore.dev>
References: <490939@nixpkgs.nixlore.dev> <490939.rc2839369122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490939#discussion_r2846818537
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linux-manual/package.nix b/pkgs/by-name/li/linux-manual/package.nix
> @@ -11,39 +10,33 @@ stdenv.mkDerivation {
> [...]
> -    # Use scripts/kernel-doc.py here, not scripts/kernel-doc because
> -    # patchShebangs skips symlinks
> -
>      patchShebangs --build \
> -      scripts/kernel-doc.py \
> -      scripts/split-man.pl
> +      tools/docs \
> +      scripts/kernel-doc.py

oh! right, that makes sense.
