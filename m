From: "fcodes0" <fcodes0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] linux-manual: make kernel-doc.py and split-man.pl executable so patchShebangs doesn't skip them
Date: Sun, 03 Aug 2025 17:01:36 +0000
Message-ID: <430657.rc2250052377@nixpkgs.nixlore.dev>
In-Reply-To: <430657.rc2250012737@nixpkgs.nixlore.dev>
References: <430657@nixpkgs.nixlore.dev> <430657.rc2250012737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430657#discussion_r2250052377
X-GitHub-Login: fcodes0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linux-manual/package.nix b/pkgs/by-name/li/linux-manual/package.nix
> @@ -25,6 +25,7 @@ stdenv.mkDerivation {
>      # Use scripts/kernel-doc.py here, not scripts/kernel-doc because
>      # patchShebangs skips symlinks
>  
> +    chmod +x scripts/kernel-doc.py scripts/split-man.pl

Thanks for the feedback! This suggestion makes sense, I'll apply those changes.
