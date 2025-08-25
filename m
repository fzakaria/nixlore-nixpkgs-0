From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] curl: enable HTTP/3 support by default
Date: Mon, 25 Aug 2025 19:55:21 +0000
Message-ID: <435914.c3221552973@nixpkgs.nixlore.dev>
In-Reply-To: <435914@nixpkgs.nixlore.dev>
References: <435914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435914#issuecomment-3221552973
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But isn't this using ngtcp2 for QUIC and only OpenSSL for crypto?
> Or am I misunderstanding some of the build options?

The ngtcp2 package supports OpenSSL 3.5 only through the `libngtcp2_crypto_ossl` helper library. I don't think this is full support.
I would prefer to use quictls in curl by default, but no one will agree to that - https://github.com/NixOS/nixpkgs/pull/179579
