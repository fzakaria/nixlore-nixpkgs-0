From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] quictls: remove; nginx/angie: remove quic flavors; haproxy: migrate to openssl
Date: Tue, 25 Nov 2025 12:13:03 +0000
Message-ID: <464333.c3575354050@nixpkgs.nixlore.dev>
In-Reply-To: <464333@nixpkgs.nixlore.dev>
References: <464333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464333#issuecomment-3575354050
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think that we should ultimately get rid of uncustomizable TLS recommendations. By which I mean, that we should expose these settings as options.

Fine by me, but I think there's a spectrum between letting people set their own options directly *and* offering well described levels that makes sense with real worlds realities, IMHO ("compatibility", "high", "pqc" are the three that comes into my mind and should be the only ones that exist.)
