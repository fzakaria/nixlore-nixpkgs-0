From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.aarch64-multiplatform.helix
Date: Wed, 13 May 2026 06:48:24 +0000
Message-ID: <519240.c4438136580@nixpkgs.nixlore.dev>
In-Reply-To: <519240@nixpkgs.nixlore.dev>
References: <519240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519240#issuecomment-4438136580
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is probably more of a bug with the tree-house-bindings crate than anything, but I am unsure.

I have encountered the same issue when building a custom project that depends on `ring`, which itself depends on `cc-rs`, which is the source of the ultimate error in the logs provided above.
