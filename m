From: "algernon" <algernon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] wolfssl: drop
Date: Sat, 28 Mar 2026 19:50:10 +0000
Message-ID: <504471.c4148700292@nixpkgs.nixlore.dev>
In-Reply-To: <504471@nixpkgs.nixlore.dev>
References: <504471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504471#issuecomment-4148700292
X-GitHub-Login: algernon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as `riemann-c-client` is concerned, the wolfssl license change is - as far as I can judge - inconsequential, the library is compatible with it either way. The package in nixpkgs builds without TLS support by default, one has to explicitly choose wolfssl or gnutls, so if someone doesn't want to have GPL-3.0-only as the combined license of `riemann-c-client` + wolfssl, they can opt to use gnutls.

In short: I don't think there's anything to do here with regards to `riemann-c-client` & wolfssl.
