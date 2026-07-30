From: "sophronesis" <sophronesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprquickframe: init at 1.1.0
Date: Thu, 30 Jul 2026 07:56:28 +0000
Message-ID: <499296.c5128157437@nixpkgs.nixlore.dev>
In-Reply-To: <499296@nixpkgs.nixlore.dev>
References: <499296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499296#issuecomment-5128157437
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

force-pushed: rebased onto latest master, bumped to the current upstream release, and squashed to a single `init` commit.

- **1.0.0 -> 1.1.0** ([upstream release](https://github.com/Ronin-CK/HyprQuickFrame/releases/tag/v1.1.0), 2026-05-10)
- squashed the init + treefmt + add-maintainer + bump commits into one `hyprquickframe: init at 1.1.0`, since this is an init PR and the intermediate history isn't meaningful for a package that doesn't exist on master yet
- every commit now carries the `Assisted-by:` trailer required by the [Automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy)

Rebuilt locally with `nix-build -A hyprquickframe` on x86_64-linux. Note `nixpkgs-review` was not re-run for the new version.

---

disclosure per the same policy: this comment was drafted with Claude Code (claude-opus-5).
