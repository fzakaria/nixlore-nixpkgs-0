From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scantpaper: init at 3.0.6
Date: Mon, 04 May 2026 10:13:33 +0000
Message-ID: <504660.rc3180804144@nixpkgs.nixlore.dev>
In-Reply-To: <504660.rc3179826653@nixpkgs.nixlore.dev>
References: <504660@nixpkgs.nixlore.dev> <504660.rc3179826653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504660#discussion_r3180804144
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scantpaper/package.nix b/pkgs/by-name/sc/scantpaper/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +      pytest-timeout
> +    ])
> +    ++ [
> +      xvfb
> +      imagemagickBig # "big" version needed for text rendering in tests
> +      poppler-utils
> +      ghostscript
> +      tesseract

Only tesseract or the other ones as well?
