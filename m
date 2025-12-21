From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtdialog: fix 404 src
Date: Sun, 21 Dec 2025 09:21:59 +0000
Message-ID: <472883.rc2637701698@nixpkgs.nixlore.dev>
In-Reply-To: <472883.patch.798e255e3f26@nixpkgs.nixlore.dev>
References: <472883@nixpkgs.nixlore.dev> <472883.patch.798e255e3f26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472883#discussion_r2637701698
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gt/gtdialog/package.nix b/pkgs/by-name/gt/gtdialog/package.nix
> @@ -10,13 +10,13 @@
> [...]
>  
> -  src = fetchurl {
> -    url = "https://foicica.com/gtdialog/download/gtdialog_${version}.zip";
> -    sha256 = "sha256-0+WBr1IZIhQjxOsKO/yuXjaTRWPObhMdGqgibcpXGtI=";
> +  src = fetchzip {
> +    url = "https://github.com/orbitalquark/gtdialog/archive/refs/tags/gtdialog_${finalAttrs.version}.zip";
> +    sha256 = "sha256-BJZP91HzGBm/G5sbKi3jyKQ2LD7l/PC1AoljthNxWtU=";
>    };

Please use `fetchFromGitHub` for this
