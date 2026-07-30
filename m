From: "sophronesis" <sophronesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hyprmod: init at 0.4.0
Date: Thu, 30 Jul 2026 07:56:32 +0000
Message-ID: <505419.c5128158048@nixpkgs.nixlore.dev>
In-Reply-To: <505419@nixpkgs.nixlore.dev>
References: <505419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505419#issuecomment-5128158048
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

force-pushed: bumped all six packages to current upstream releases and collapsed the history to **one `init` commit per package** (was 18 commits of init-then-bump churn, which is noise for packages that don't exist on master yet).

| package | was | now |
|---|---|---|
| `python313Packages.hyprland-schema` | 0.6.1 | **0.7.0** |
| `python313Packages.hyprland-socket` | 0.12.1 | **0.12.2** |
| `python313Packages.hyprland-config` | 0.9.6 | **0.9.14** |
| `python313Packages.hyprland-monitors` | 0.7.0 | **0.8.0** |
| `python313Packages.hyprland-state` | 0.4.2 | **0.4.4** |
| `hyprmod` | 0.3.0 | **0.4.0** |

Commits are ordered libraries-first, application last. The PR body's dependency list was still quoting the original 0.4.x/0.9.1 versions and has been corrected. Every commit carries the `Assisted-by:` trailer per the [Automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy).

All six rebuilt locally with `nix-build` on x86_64-linux. `nixpkgs-review` was not re-run.

---

disclosure per the same policy: this comment was drafted with Claude Code (claude-opus-5).
