From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] curl: enable HTTP/3 support by default
Date: Fri, 22 Aug 2025 21:19:56 +0000
Message-ID: <435914.c3215689905@nixpkgs.nixlore.dev>
In-Reply-To: <435914@nixpkgs.nixlore.dev>
References: <435914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435914#issuecomment-3215689905
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I'm not mistaken, OpenSSL's implementation of the QUIC protocol has performance issues compared to QuicTLS.

But isn't this using ngtcp2 for QUIC and only OpenSSL for crypto?
Or am I misunderstanding some of the build options?
