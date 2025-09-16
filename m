From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] curl: enable HTTP/3 support by default
Date: Tue, 16 Sep 2025 12:38:41 +0000
Message-ID: <435914.c3298571786@nixpkgs.nixlore.dev>
In-Reply-To: <435914@nixpkgs.nixlore.dev>
References: <435914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435914#issuecomment-3298571786
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now Samba package with QUIC support based on ngtcp2 library has been released. Probably soon QUIC module for Linux kernel will be released. And none of them support OpenSSL's QUIC implementation.

If necessary, quictls can be replaced with wolfSSL, BoringSSL, aws-lc or libressl.
