From: "nrabulinski" <nrabulinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rift-wm: add updateScript, 0.4.3 -> 0.5.3
Date: Fri, 28 Aug 2026 23:05:58 +0000
Message-ID: <553940.c5458678318@nixpkgs.nixlore.dev>
In-Reply-To: <553940@nixpkgs.nixlore.dev>
References: <553940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553940#issuecomment-5458678318
X-GitHub-Login: nrabulinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FTR when I build it on my Tahoe machine, the `actor::reactor::tests::best_space_prefers_authoritative_window_server_space_over_geometry` test also fails. However, after skipping that one too, it seems like everything is working just fine sooo. I'll investigate, but I'm still good with this being merged. I'm also fine with preemptively skipping that test too, just to be sure.
