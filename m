From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs-slim_26: fix gcc16 build on aarch64-linux
Date: Mon, 05 Oct 2026 08:47:17 +0000
Message-ID: <570428.rc4182193911@nixpkgs.nixlore.dev>
In-Reply-To: <570428.patch.9907adc0d10c@nixpkgs.nixlore.dev>
References: <570428@nixpkgs.nixlore.dev> <570428.patch.9907adc0d10c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570428#discussion_r4182193911
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/memcpy-climits.patch b/pkgs/development/web/nodejs/memcpy-climits.patch
> @@ -0,0 +1,21 @@
> +From 3efa9faedf576b3e72441f0e021c183b4ae855ca Mon Sep 17 00:00:00 2001
> +From: Antoine du Hamel <duhamelantoine1995@gmail.com>
> +Date: Sun, 04 Oct 2026 23:20:27 +0200
> +Subject: [PATCH] fix compilation with GCC 16 on arm64
> +
> +Change-Id: I2cbe5f2a68d4a69bac48eea876ff0ed0cb589171
> +Bug: https://github.com/nodejs/node/pull/66497#issuecomment-5978321562

nit: it would make sense to link to the source for reference
```suggestion
Bug: https://github.com/nodejs/node/pull/66497#issuecomment-5978321562
Reviewed-on: https://chromium-review.googlesource.com/c/v8/v8/+/8500805
```
