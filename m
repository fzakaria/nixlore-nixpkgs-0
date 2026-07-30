From: "sophronesis" <sophronesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastflix: init at 6.2.1
Date: Thu, 30 Jul 2026 07:56:31 +0000
Message-ID: <501444.c5128157885@nixpkgs.nixlore.dev>
In-Reply-To: <501444@nixpkgs.nixlore.dev>
References: <501444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501444#issuecomment-5128157885
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

force-pushed: bumped to the current upstream release and squashed to a single `init` commit.

- **6.1.1 -> 6.2.1** ([upstream release](https://github.com/cdgriffith/FastFlix/releases/tag/6.2.1), 2026-03-21)
- the four new python dependencies (`iso639-lang`, `reusables`, `ffmpeg-normalize`, `pgsrip`) are unchanged and were already at their latest versions
- `Assisted-by:` trailer added per the [Automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy)

Rebuilt locally with `nix-build -A fastflix` on x86_64-linux. `nixpkgs-review` was not re-run.

---

disclosure per the same policy: this comment was drafted with Claude Code (claude-opus-5).
