From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: 7.1.2-12 -> 7.1.2-13
Date: Sun, 25 Jan 2026 10:01:48 +0000
Message-ID: <482404.c3796359856@nixpkgs.nixlore.dev>
In-Reply-To: <482404@nixpkgs.nixlore.dev>
References: <482404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482404#issuecomment-3796359856
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nuking the hash and refetching fixed it.
```
nixpkgs on  HEAD (7390f30) [!]
❯  nix build .#imagemagick; ./result/bin/magick --version

Version: ImageMagick 7.1.2-13 Q16-HDRI x86_64 2fae24192:20260118 https://imagemagick.org
Copyright: (C) 1999 ImageMagick Studio LLC
License: https://imagemagick.org/license/
Features: Cipher DPC HDRI OpenMP(4.5)
Delegates (built-in): bzlib cairo djvu fftw fontconfig freetype heic jng jp2 jpeg jxl lcms lqr openexr pangocairo png raqm raw rsvg tiff webp x xml zlib zstd
Compiler: gcc (15.2)
```

That was a good catch, thanks.
