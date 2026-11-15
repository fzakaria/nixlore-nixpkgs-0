From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.aioquic_1_2: move to proper package; mitmproxy: use aioquic_1_2 properly
Date: Sun, 15 Nov 2026 16:54:26 +0000
Message-ID: <588368.r5911811075@nixpkgs.nixlore.dev>
In-Reply-To: <588368@nixpkgs.nixlore.dev>
References: <588368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588368#pullrequestreview-5911811075
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

"One version of a library can exist in the PYTHONPATH" is indeed a known limitation of the Python ecosystem. (We don't have pythonCatchConflictsHook for no reason!)

"We must therefore only use unversioned attributes in library dependencies, even if this cannot be done without breaking client libraries" doesn't follow from that, in my view.

I'll make a docs PR.
