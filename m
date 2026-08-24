From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elmPackages.elm: 0.19.1 -> 0.19.2
Date: Mon, 24 Aug 2026 01:45:05 +0000
Message-ID: <541199.c5389768969@nixpkgs.nixlore.dev>
In-Reply-To: <541199@nixpkgs.nixlore.dev>
References: <541199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541199#issuecomment-5389768969
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still happy to see this land as-is, but FYI I've started work to codify some simple tests for elm and related tooling: https://github.com/NixOS/nixpkgs/compare/master...jerith666:nixpkgs:elm-tests.

Still working my way through the list (and PRs into that branch are appreciated!), but hopefully this'll give us a good baseline as to what works with 0.19.1 and what doesn't, and then we can triage any issues that crop up with this or future updates.
