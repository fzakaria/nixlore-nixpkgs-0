From: "mornepousse" <mornepousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coin3d: link zlib instead of dlopening it at runtime
Date: Sat, 15 Aug 2026 19:54:00 +0000
Message-ID: <553049.c5303962671@nixpkgs.nixlore.dev>
In-Reply-To: <553049@nixpkgs.nixlore.dev>
References: <553049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553049#issuecomment-5303962671
X-GitHub-Login: mornepousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I missed the automation/AI policy when I opened this — disclosure added
to the commit and below.

To be explicit about what it covers: Claude Code (Claude Opus 5) did the
investigation, ran the before/after tests quoted in the description, and
drafted the summary. I made the change, reviewed it, and verified the fix in
the FreeCAD GUI myself before submitting — I'd seen the same `.wrz` render
nothing earlier the same day.

For what it's worth, I only work on packages I actually use, so I can check a
result rather than assume it.

Happy to adjust the disclosure or close the PR if that's not what you want here.
