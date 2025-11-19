From: "simonzkl" <simonzkl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libpq: fails to cross-compile on darwin for linux
Date: Wed, 19 Nov 2025 15:51:52 +0000
Message-ID: <462605.c3553445219@nixpkgs.nixlore.dev>
In-Reply-To: <462605@nixpkgs.nixlore.dev>
References: <462605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462605#issuecomment-3553445219
X-GitHub-Login: simonzkl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It actually depens on `aarch64-unknown-linux-gnu-gcc-wrapper` through `openssl-aarch64-unknown-linux-gnu-3.6.0`. So this is an issue in OpenSSL.
