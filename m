From: "caverav" <caverav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: 0.47.0 -> 0.67.0
Date: Sat, 31 Oct 2026 00:27:42 +0000
Message-ID: <581134.c6536489939@nixpkgs.nixlore.dev>
In-Reply-To: <581134@nixpkgs.nixlore.dev>
References: <581134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581134#issuecomment-6536489939
X-GitHub-Login: caverav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we need to land this update before upstream responds, I'd prefer temporarily backporting the [dependency-fix commit](https://github.com/google-gemini/gemini-cli/commit/21bea57d7650fd7eb29c924a6b5edb73c6e00a2f) through `fetchpatch2` instead of the six-pin loop. That approach passed a local build and basic CLI checks on x86_64-linux.

@taranarmo , since you opened the upstream issue and PR and previously maintained this package, what do you think? Is following up upstream still worth pursuing, or is there context from your earlier work that would favor a downstream fix for now?
