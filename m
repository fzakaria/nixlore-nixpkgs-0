From: "jeafleohj" <jeafleohj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: 0.136.0 -> 0.137.0
Date: Sat, 06 Jun 2026 05:15:15 +0000
Message-ID: <528330.c4637493885@nixpkgs.nixlore.dev>
In-Reply-To: <528330@nixpkgs.nixlore.dev>
References: <528330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528330#issuecomment-4637493885
X-GitHub-Login: jeafleohj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@delafthi Quick question regarding the Transparency section of the new automation/AI policy:

https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#transparency

The policy states that LLM-assisted commits should use an `Assisted-by:` trailer and that `Co-authored-by` does not satisfy that requirement.

This commit only contains `Co-Authored-By: Claude Opus 4.8` — should that be replaced with `Assisted-by:`, or should both trailers be used together?
