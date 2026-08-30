From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] esphome: 2026.6.5 -> 2026.8.0
Date: Sun, 30 Aug 2026 20:10:16 +0000
Message-ID: <549709.c5470985224@nixpkgs.nixlore.dev>
In-Reply-To: <549709@nixpkgs.nixlore.dev>
References: <549709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549709#issuecomment-5470985224
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda @karlbeecken Yes, this regression is to be expected and the reason I specifically blocked [1] this PR until #550245 is merged. I do not quite understand why my block was ignored, as we've now broken users setups for little gain.

The fix is to either revert this PR or finish #550245. I didn't have the time yet to address the newest review comments in #550245, and it might take a few more days until I find the time. Until then, the ESPHome service will remain broken.

[1] Link: https://github.com/NixOS/nixpkgs/pull/549709#pullrequestreview-4874128412
Obviously, I can't actually *block* a merge as a non-committer but merely "suggest changes" (IIUC correctly GitHub calls this "request changes" when a committer does it), but the point stands that the PR was known to definitely cause unnecessary and preventable breakage. Is there another way I can voice my strong disagreement and prevent a PR from being merged, other than applying for the commit bit?
