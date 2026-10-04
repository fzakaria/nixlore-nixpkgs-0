From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] python3Packages.openai: 2.53.0 -> 3.14.1
Date: Sun, 04 Oct 2026 21:33:34 +0000
Message-ID: <564353.c5984618804@nixpkgs.nixlore.dev>
In-Reply-To: <564353@nixpkgs.nixlore.dev>
References: <564353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564353#issuecomment-5984618804
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update:
I need to stop for now, still very limited on how much exertion I can do.

TODO:
1. `home-assistant` patch: anything that uses `openai` also needs `httpx2`.
2. Check remaining failures. They're all due to a python 3.12 build dependency failing (there's a PR from @fabaff that fixes it)
