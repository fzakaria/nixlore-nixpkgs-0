From: "sophronesis" <sophronesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminal-oscilloscope: init at 0.1.0-unstable-2026-04-07
Date: Thu, 30 Jul 2026 07:56:29 +0000
Message-ID: <507228.c5128157600@nixpkgs.nixlore.dev>
In-Reply-To: <507228@nixpkgs.nixlore.dev>
References: <507228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507228#issuecomment-5128157600
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

force-pushed: bumped the unstable pin and squashed to a single `init` commit.

- **`0.1.0-unstable-2026-04-05` -> `0.1.0-unstable-2026-04-07`** (rev `cdd3523` -> `f2a94be`, 5 commits upstream)
- kept the `0.1.0-` prefix deliberately: `osc.nimble` declares `version = "0.1.0"`, so dropping it to a bare `0-unstable-` would have been a version *downgrade* in nix's ordering
- `lock.json` is unchanged - no nim dependency changes in that range
- `Assisted-by:` trailer added per the [Automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy)

Rebuilt locally with `nix-build -A terminal-oscilloscope` on x86_64-linux. `nixpkgs-review` was not re-run.

---

disclosure per the same policy: this comment was drafted with Claude Code (claude-opus-5).
