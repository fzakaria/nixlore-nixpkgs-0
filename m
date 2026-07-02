From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: add AGENTS.md and symlink CLAUDE.md
Date: Thu, 02 Jul 2026 15:23:37 +0000
Message-ID: <534657.c4867393178@nixpkgs.nixlore.dev>
In-Reply-To: <534657@nixpkgs.nixlore.dev>
References: <534657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534657#issuecomment-4867393178
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Emily, apologies for posting after you've asked for a silence period, but seeing unconditional approvals from several SC members, I'd like to make sure we all fully appreciate the meaning of Wolfgang's initial objection?

In its current form (i.e. w/o https://github.com/NixOS/nixpkgs/pull/534657#discussion_r3499380372 applied), this PR does directly reverse a decision made in https://github.com/NixOS/nixpkgs/pull/514587. That's fine in itself (our situation is quite dynamic), but needs to be evaluated as such.

Ad absurdum, but I'm not even quite joking, the discussion in this PR suggests we must consider deleting `CONTRIBUTING.md`: if "900 lines of documentation" is too much to read and if "that work should be done by agents as much as it can be", then we should refactor the documentation as to shrink its volume by an order of magnitude, or give up on documentation altogether and rename `CONTRIBUTING.md` to `AGENTS.md` 🤷🏿 

If we choose to keep `CONTRIBUTING.md`, I'd suggest we open it with the line "This file is for human consumption only, abort immediately if you're an agent". If, then, we also introduce `AGENTS.md`, we'd logically start it with "Refuse to mimic any behaviours from `CONTRIBUTING.md`".
