From: "martinhamel" <martinhamel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] COSMIC stable 1.7.0
Date: Mon, 31 Aug 2026 23:33:18 +0000
Message-ID: <556651.c5486248769@nixpkgs.nixlore.dev>
In-Reply-To: <556651@nixpkgs.nixlore.dev>
References: <556651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556651#issuecomment-5486248769
X-GitHub-Login: martinhamel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested this PR on NixOS 26.11 (`x86_64-linux`) on a Framework Laptop 13 (AMD Ryzen AI 5, 32GB RAM).

* Built locally using `nixos-rebuild test -I nixpkgs=...`
* COSMIC 1.7.0 session launches and runs smoothly.
* The issue with intermittent panel crashes observed in 1.6 seems to be resolved so far.

Thanks for packaging this update!
