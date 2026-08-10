From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sparrow: 2.4.2 -> 2.5.3, fix native library loading, fix cross compilation
Date: Mon, 10 Aug 2026 03:22:28 +0000
Message-ID: <549066.c5235514978@nixpkgs.nixlore.dev>
In-Reply-To: <549066@nixpkgs.nixlore.dev>
References: <549066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549066#issuecomment-5235514978
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am far from being a Nix or bitcoin expert and even further from a cybersecurity expert.
For me, I think that while we try our best to provide all the libs used by Sparrow (which is currently not the case) and build it almost like they do in the upstream repo, we did our job.
I do not see a lot of cybersecurity issues that could come from miss-packaging. 
Maybe a missing lib and then a scenario like the coldcard, where the software uses some backup methods that are less/not safe compared to the expected first method with all the libs. But this still seems pretty improbable to me.
I think our main and most important thing to do is to keep Sparrow as up-to-date as possible.


I will also ask for more "expert" POV in the matrix security room on this (https://matrix.to/#/#security-discuss:nixos.org).
