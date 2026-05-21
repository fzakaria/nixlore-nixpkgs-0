From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libheif: 1.21.2 -> 1.22.0
Date: Thu, 21 May 2026 22:53:32 +0000
Message-ID: <522114.c4513404347@nixpkgs.nixlore.dev>
In-Reply-To: <522114@nixpkgs.nixlore.dev>
References: <522114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522114#issuecomment-4513404347
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `imagemagick` fails to build with this PR. Upstream issue is [ImageMagick/ImageMagick#8747](https://github.com/ImageMagick/ImageMagick/issues/8747), and they say to try with [strukturag/libheif@ef124f9](https://github.com/strukturag/libheif/commit/ef124f9988e57a06ad6d102c236d2bb4b82aef5d)
> 
> > I hate running nixpkgs-review on such entrained packages on staging. Its extremely slow and tends to bloat my nix store. There must be a better way
> 
> I'd just build (parts of?) `.passthru.tests`. `nixpkgs-review` for such a thing is near impossible

I know, i already started. Some build failures already started cropping up.
It seems imagemagick and pillow-heif are unhappy due to changes in `heif_bad_pixel`
