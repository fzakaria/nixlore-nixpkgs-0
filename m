From: "mse63" <mse63@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keyd 2.5.0 -> 2.6.0
Date: Sat, 27 Dec 2025 21:03:55 +0000
Message-ID: <474495.c3694223417@nixpkgs.nixlore.dev>
In-Reply-To: <474495@nixpkgs.nixlore.dev>
References: <474495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474495#issuecomment-3694223417
X-GitHub-Login: mse63
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you! I'm glad to have my first PR to nixpkgs.

As for the syntax of the module update, I wasn't sure about that myself. I looked at the commit history of this file and of similar services like kanata and saw both nixos/keyd and nixos/services.keyd used on different occasions. Rechecking now, it seems like the nixos/keyd syntax is more common, so I'll assume that one is correct and switch to that.
