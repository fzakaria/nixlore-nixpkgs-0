From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] calamares: 3.3.13 -> 3.4.0, qt6-ize, clean up
Date: Thu, 07 Aug 2025 15:47:31 +0000
Message-ID: <430636.r3097672441@nixpkgs.nixlore.dev>
In-Reply-To: <430636@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636#pullrequestreview-3097672441
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thank you for this!

The vendoring merge is incorrect: the second parent of f08cde4ef6e88585aa8fcf1aa0d7c10307a5a9dd is 4ca31c1a6e3ac4d5b7733fc64662f7eb9c7754aa, which does not match the hash of https://github.com/NixOS/calamares-nixos-extensions/commit/63620df329c29fafc4928414fcde5d73f5b24f31. I think you accidentally rewrote all the commits; please fix that.

Otherwise, looks mostly good to me.
