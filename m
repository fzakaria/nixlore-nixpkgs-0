From: "sophronesis" <sophronesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nirimod: init at 0-unstable-2026-07-27
Date: Thu, 30 Jul 2026 07:56:30 +0000
Message-ID: <511328.c5128157753@nixpkgs.nixlore.dev>
In-Reply-To: <511328@nixpkgs.nixlore.dev>
References: <511328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511328#issuecomment-5128157753
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

force-pushed again, on top of the trailer fix: bumped the unstable pin to current `main` and squashed to a single `init` commit (@coolGi69's earlier point about not stacking bumps onto an init PR).

- **`0-unstable-2026-04-30` -> `0-unstable-2026-07-27`** (rev `afb2b7c` -> `fb62bb3`, 33 commits upstream)
- title updated - it still said `0-unstable-2026-04-18`, which was stale by two revisions
- upstream still has no tagged releases, so the `0-unstable-<date>` scheme stays

Rebuilt locally with `nix-build -A nirimod` on x86_64-linux. `nixpkgs-review` was not re-run for this revision.

---

disclosure per the same policy: this comment was drafted with Claude Code (claude-opus-5).
