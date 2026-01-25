From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: 7.1.2-12 -> 7.1.2-13
Date: Sun, 25 Jan 2026 01:58:14 +0000
Message-ID: <482404.c3795825378@nixpkgs.nixlore.dev>
In-Reply-To: <482404@nixpkgs.nixlore.dev>
References: <482404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482404#issuecomment-3795825378
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cherry-picked the commit onto master and got
```
$ nix-build -A imagemagick && ./result/bin/magick --version      
/nix/store/m4gxjbwa5rq59cdgr6dir11n2hman282-imagemagick-7.1.2-13
Version: ImageMagick 7.1.2-11 Q16-HDRI x86_64 3f47b60c0:20251211 https://imagemagick.org
Copyright: (C) 1999 ImageMagick Studio LLC
License: https://imagemagick.org/script/license.php
Features: Cipher DPC HDRI OpenMP(4.5) 
Delegates (built-in): bzlib cairo djvu fftw fontconfig freetype heic jng jp2 jpeg jxl lcms lqr openexr pangocairo png raqm raw rsvg tiff webp x xml zlib zstd
Compiler: gcc (15.2)
