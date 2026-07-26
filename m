From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: fix segfaults and test timeout on darwin
Date: Sun, 26 Jul 2026 18:21:50 +0000
Message-ID: <545925.c5084791723@nixpkgs.nixlore.dev>
In-Reply-To: <545925@nixpkgs.nixlore.dev>
References: <545925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545925#issuecomment-5084791723
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `NTL_TLS_HACK=off` data point: I still get the same linker failure as without it. This does not seem to be the right fix.

Just to check, this is on top of the present PR, right? That is, making all dependencies use a NTL built with NTL_TLS_HACK=off  (but with threads) as well.
