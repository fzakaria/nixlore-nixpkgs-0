From: "sophronesis" <sophronesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminal-oscilloscope: init at 0.1.0-unstable-2026-04-07
Date: Thu, 30 Jul 2026 17:32:18 +0000
Message-ID: <507228.c5134181425@nixpkgs.nixlore.dev>
In-Reply-To: <507228@nixpkgs.nixlore.dev>
References: <507228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507228#issuecomment-5134181425
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased onto current master and force-pushed - CI is green now.

The earlier `prepare` failure was not a code problem. GitHub timed out computing mergeability after the previous force-push (`Not retrying anymore. It's likely that GitHub is having internal issues`), which left `prepare.js` resolving a stale `merge_commit_sha`. Rebasing gave it a fresh merge base; `prepare`, `Lint / treefmt`, `Lint / parse` and `Lint / nixpkgs-vet` all pass.

Still at `0.1.0-unstable-2026-04-07` (rev `f2a94be`), rebuilt on current master.

---

disclosure per the [Automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy): this comment was drafted with Claude Code (claude-opus-5).
