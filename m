From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: add AGENTS.md and symlink CLAUDE.md
Date: Wed, 01 Jul 2026 18:52:22 +0000
Message-ID: <534657.c4859089613@nixpkgs.nixlore.dev>
In-Reply-To: <534657@nixpkgs.nixlore.dev>
References: <534657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534657#issuecomment-4859089613
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it might help to share a repro for whatever it is that this PR fixes. like `nix-shell -p $some-agent-harness --run 'agent "fix $thing"'` before and after.

edit: i say this because:
1. future models/harnesses might be smart enough to succeed without AGENTS.md wherever the current models are failing. a repro allows us to evaluate any future PR seeking to remove AGENTS.md.
2. i expect this PR will regress the use of agents inside nixpkgs for purposes _other_ than direct contribution. a repro lets users affected in such ways fix their own workflows without regressing yours.
