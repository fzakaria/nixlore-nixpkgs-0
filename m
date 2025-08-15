From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Full: obsolete and remove
Date: Fri, 15 Aug 2025 00:20:37 +0000
Message-ID: <433833.r3122488571@nixpkgs.nixlore.dev>
In-Reply-To: <433833@nixpkgs.nixlore.dev>
References: <433833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433833#pullrequestreview-3122488571
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

There are tests in `Lib/test/test_tkinter` and `Lib/test/tkinterdata` that we should probably try to preserve and run.

There are a couple downstream users in CPython: `turtle` (and `turtledemo`) and `idlelib` (including the IDLE application). I guess we could bundle them into this package, but it probably makes more sense to apply the same trick to those as separate module packages. They’re both used a fair amount in education, I think, so it would be best to keep them available unless they’re onerous to package.
