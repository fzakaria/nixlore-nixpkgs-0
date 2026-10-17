From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.cqueues: install for the selected Lua interpreter
Date: Sat, 17 Oct 2026 17:45:41 +0000
Message-ID: <574857.c6237933610@nixpkgs.nixlore.dev>
In-Reply-To: <574857@nixpkgs.nixlore.dev>
References: <574857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574857#issuecomment-6237933610
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the rockspec mandates 5.5. I wonder if it's the maintainer intention. Might be worth syncing with him since he is active. Without the LLM, not sure one would have found the mistakes, e.g., `nix-build -A lua51Packages.cqueues` builds fine on master. There is a "regress" folder on the repo that acts as tests. Couldn't find a target in Makefile to launch them but would be nice if we could run them to catch those errors/ask maintainer to make it easier for us to run them.
