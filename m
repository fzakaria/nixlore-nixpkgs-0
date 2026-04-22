From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.spectacle: fix OCR runtime loading
Date: Wed, 22 Apr 2026 09:28:40 +0000
Message-ID: <512240.c4295087164@nixpkgs.nixlore.dev>
In-Reply-To: <512240@nixpkgs.nixlore.dev>
References: <512240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512240#issuecomment-4295087164
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also I wonder if it makes sense to use unwrapped Tesseract here, and then have a wrapper set `TESSDATA_PREFIX`... That might be out of scope for this particular change though.
