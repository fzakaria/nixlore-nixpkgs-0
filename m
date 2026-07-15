From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] ld64: disable hardening again
Date: Wed, 15 Jul 2026 02:30:51 +0000
Message-ID: <536365.c4976279969@nixpkgs.nixlore.dev>
In-Reply-To: <536365@nixpkgs.nixlore.dev>
References: <536365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536365#issuecomment-4976279969
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Phew… I think I’ve reverted everything listed here and at least one PR that wasn’t.

Very sorry about the breakage here; we probably should have scrapped the cycle over this originally.

This should land in the channels with the current `staging-next` cycle in the next 1–2 weeks. If there are others I’ve missed, please open PRs to `staging-next` reverting them and I’ll merge. If anything else needs fixing in the meantime, you can open two PRs simultaneously, one that has just the fix and one that has the fix + revert, and I’ll merge the second into `staging-next` once the first makes its way through the periodic merges.
