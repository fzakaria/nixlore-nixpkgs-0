From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libksba: 1.8.0 -> 1.8.1
Date: Sat, 05 Sep 2026 04:21:35 +0000
Message-ID: <556279.r5119764285@nixpkgs.nixlore.dev>
In-Reply-To: <556279@nixpkgs.nixlore.dev>
References: <556279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556279#pullrequestreview-5119764285
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

diff is *tiny*: https://github.com/gpg/libksba/compare/libksba-1.8.0...libksba-1.8.1. looks extremely low risk. `libksba` and `gnupg` (the main consumer) build fine on x86_64-linux.

edit: not marking for auto backport since 26.05 isn't on 1.8.0 since this'll need some manual intervention if we want it backported.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
