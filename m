From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fbpdf: init at 2025-01-25
Date: Thu, 25 Jun 2026 17:12:33 +0000
Message-ID: <535271.rc3476258075@nixpkgs.nixlore.dev>
In-Reply-To: <535271.patch.7d7f17a8486a@nixpkgs.nixlore.dev>
References: <535271@nixpkgs.nixlore.dev> <535271.patch.7d7f17a8486a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535271#discussion_r3476258075
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fb/fbpdf/package.nix b/pkgs/by-name/fb/fbpdf/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    libjpeg
> +    poppler
> +  ];
> +
> +  #nixpkg's mupdf exposes a single shared libmupdf while fbpdf's upstream
> +  #Makefile links against older split mupdf libraries (libmupdf-third,
> +  #libmupdf-pkcs7, libmupdf-threads). Patch the link flags to match
> +  #current nixpkgs mupdf.

is there an issue upstream about this?
