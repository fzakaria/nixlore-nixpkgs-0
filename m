From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: trilium-desktop (nixos-26.05)
Date: Tue, 28 Jul 2026 21:19:36 +0000
Message-ID: <546491.c5109798750@nixpkgs.nixlore.dev>
In-Reply-To: <546491@nixpkgs.nixlore.dev>
References: <546491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/546491#issuecomment-5109798750
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pat42smith ,

> b. api.axios removed. This is actually a security fix, so raises a question: which is more important, avoiding incompatible changes or fixing security problems?

Luckily it's not really a security fix because we never shipped the compromised version of axios (we almost did). It's a breaking change for people using axios in their scripts.

> Would it be possible to update the trilium package to a newer version, and have a trilium_0_102 package for those actually depending on api.axios?

This sounds like a good compromise. What do you think, @FliegendeWurst .

Either way, my opinion as a maintainer of Trilium is that we generally move pretty fast with our releases, compared to nixpkgs (especially stable versions), so I personally prefer using flakes.
