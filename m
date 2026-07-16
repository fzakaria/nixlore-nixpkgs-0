From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: add AGENTS.md and symlink CLAUDE.md
Date: Thu, 16 Jul 2026 04:22:34 +0000
Message-ID: <534657.c4988151351@nixpkgs.nixlore.dev>
In-Reply-To: <534657@nixpkgs.nixlore.dev>
References: <534657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534657#issuecomment-4988151351
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per @wolfgangwalther:
>Putting an AGENTS.md file in the repo root is not tolerating. It's signaling.

Adding onto this- putting the `CLAUDE.md` symlink is not just signaling, it's signaling in favor of unfree software, right in the root directory of our free project.  At least `AGENTS.md` is agent-agnostic and leaves room for all sorts of agents, free or unfree.  @adamcstephens proposed a very reasonable solution here that may have gotten lost in the deluge of comments:
>I don't think we should include this symlink, but instead add CLAUDE.md to .gitignore so it's trivial for Claude users to symlink themselves. Looking in that file we also exclude vscode, jetbrains, and helix files, and this feels equivalent to me when it comes to a specific/singular tool.
