From: "Merikei" <Merikei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pipx
Date: Thu, 28 May 2026 21:57:50 +0000
Message-ID: <525124.c4568677432@nixpkgs.nixlore.dev>
In-Reply-To: <525124@nixpkgs.nixlore.dev>
References: <525124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525124#issuecomment-4568677432
X-GitHub-Login: Merikei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also notice you have `uv` package.
Just noticed it [provides](https://search.nixos.org/packages?channel=26.05&query=uvx#show=uv) `uvx` which Gentoo [suggests using](https://bugs.gentoo.org/971387#c0) “If you need pipx functionality” with their recent removal of `pipx` because of tests that are hard to pass offline.

Edit: note warning in package details about it using dynamically-linked libraries by default
