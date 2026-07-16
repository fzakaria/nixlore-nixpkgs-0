From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bookworm: fix version scheme
Date: Thu, 16 Jul 2026 09:43:09 +0000
Message-ID: <542412.r4712413078@nixpkgs.nixlore.dev>
In-Reply-To: <542412@nixpkgs.nixlore.dev>
References: <542412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542412#pullrequestreview-4712413078
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Verified that upstream release 1.1.2 predates the pinned commit by 311 commits and that the pinned source still declares version 1.1.2. `builtins.compareVersions` confirms that `1.1.2-unstable-2026-05-28` sorts after both `1.1.2` and the previous day's unstable version. `nixpkgs-review pr 542412 -p bookworm` builds successfully on x86_64-linux. The public binary reports version 1.1.2, displays its help, and rejects an unknown option.

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)

Reviewed-by: geri1701 <geri1701@users.noreply.github.com>
