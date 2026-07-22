From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitignore: add AGENTS.md and CLAUDE.md
Date: Wed, 22 Jul 2026 07:09:40 +0000
Message-ID: <544374.r4751888992@nixpkgs.nixlore.dev>
In-Reply-To: <544374@nixpkgs.nixlore.dev>
References: <544374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544374#pullrequestreview-4751888992
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please note that my comment below is for a general, future discussion. I am not immediately opposed to adding these files to our `.gitignore`.

I feel as though we should revise our `.gitignore` and remove references to proprietary tools used by a minority of the community, as things like `CLAUDE.md`, `.vscode` or `.idea` should really be in a user's personal, global `.gitignore`, and not in our repo. This is similar to having `.jj` in one's gitignore. Jujutsu is smart enough to set up its own `.gitignore` entry and not bother the repository with its own paths. We really need to stop bending the knee to proprietary tooling that can't or won't get their shit together, but in the interest of not blocking this, I would be fine with merging a `CLAUDE.md` entry so long as there are no blockers to removing it later alongside the other proprietary tools, per our stance of "tolerating but not encouraging".
