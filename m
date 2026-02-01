From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] vikunja, vikunja-desktop: 0.24.6 -> 1.0.0
Date: Sun, 01 Feb 2026 16:45:13 +0000
Message-ID: <485860.r3736181313@nixpkgs.nixlore.dev>
In-Reply-To: <485860@nixpkgs.nixlore.dev>
References: <485860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485860#pullrequestreview-3736181313
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for doing the update. I'm a bit confused that the hashes haven't changed.

Have you verified, that it's actually the new sources used?

(Hint: try to use `lib.fakeHash` since this will force nix to compute the new hashes)
