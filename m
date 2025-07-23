From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python313Packages.img2pdf
Date: Wed, 23 Jul 2025 18:16:23 +0000
Message-ID: <427062.c3109640088@nixpkgs.nixlore.dev>
In-Reply-To: <427062@nixpkgs.nixlore.dev>
References: <427062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427062#issuecomment-3109640088
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Imagemagick has fixed the issue in https://github.com/ImageMagick/ImageMagick/commit/2d055c2d0ef0e5df1d7e44b039470ce5e04ef8a5, and I can confirm the `test_png_rgba8` and `test_png_gray8a` tests in `img2pdf` pass with https://github.com/ImageMagick/ImageMagick/commit/95eb90d2b11d8876839c2b6a769c40f04a3fca8f. However the CMYK tests still fail, perhaps with a different root cause.
