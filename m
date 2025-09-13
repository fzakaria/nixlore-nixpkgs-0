From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bcachefs: add boot.bcachefs.package
Date: Sat, 13 Sep 2025 22:36:55 +0000
Message-ID: <442667.c3288916050@nixpkgs.nixlore.dev>
In-Reply-To: <442667@nixpkgs.nixlore.dev>
References: <442667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442667#issuecomment-3288916050
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since we will be adding a Bcachefs kernel module (as a separate package). It makes sense to use the latest tools (made from unstable master commit)

Presumably we should follow stable releases of the module and tools rather than offering users the choice of Git commits you are concerned about the stability of vs. unmaintained in‐tree code.
