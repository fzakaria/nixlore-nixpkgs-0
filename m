From: "BohdanTkachenko" <BohdanTkachenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antigravity-hub: init at 2.12.2
Date: Thu, 10 Sep 2026 02:50:37 +0000
Message-ID: <524225.c5611914375@nixpkgs.nixlore.dev>
In-Reply-To: <524225@nixpkgs.nixlore.dev>
References: <524225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524225#issuecomment-5611914375
X-GitHub-Login: BohdanTkachenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased on master and rewritten for 2.12.2 addressing all threads: sources.json dropped, update.sh reduced to update-source-version, LD_LIBRARY_PATH replaced by runtimeDependencies plus appendRunpaths for ANGLE, wrapGAppsHook3 with makeShellWrapper, desktop entry aligned with upstream's .deb. Built on x86_64-linux and aarch64-linux evaluated; smoke-tested under Xvfb. Replies and this rework were assisted by Claude Code (Claude Fable 5.1) and reviewed by me.
