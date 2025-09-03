From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: add uutils-coreutils stdenv (rebased)
Date: Wed, 03 Sep 2025 18:11:12 +0000
Message-ID: <439351.c3250261921@nixpkgs.nixlore.dev>
In-Reply-To: <439351@nixpkgs.nixlore.dev>
References: <439351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439351#issuecomment-3250261921
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais we should not expect patch burden or additional load on stdenv, due to its opt-in nature. The point of uutils is to be a replacement for coreutils. Any behavioral differences should be reported to uutils upstream and not be patched or special-cased here. Ubuntu is also [moving to oxidize](https://discourse.ubuntu.com/t/carefully-but-purposefully-oxidising-ubuntu/56995) their distribution as well, and replacing coreutils with uutils is part of that.
