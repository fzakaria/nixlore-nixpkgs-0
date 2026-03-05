From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Security review team
Date: Thu, 05 Mar 2026 21:03:01 +0000
Message-ID: <494349.c4007772514@nixpkgs.nixlore.dev>
In-Reply-To: <494349@nixpkgs.nixlore.dev>
References: <494349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494349#issuecomment-4007772514
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The focus is on review, rather than on merge. With security-sensitive package PRs, having timely merge with appropriate review is critical. Is the intention that a ✅ from @NixOS/security-review will get merged by the reviewer quickly?

> Finally, as a practical matter, I use an LLM to help understand the upstream changes for security-relevant software

There's two axis:
- Preventative vs reactive
- Nixpkgs vs upstream vulns

The team is specifically for preventative Nixpkgs vulns. In other words: **Our only responsibility is to prevent malicious Nixpkgs PRs from being merged**, not to merge non-malicious PRs, or anything about upstream vulns.

Considering that, I think it's probably best that we don't give PR approvals to not be misleading about what was reviewed.

Instead, we are already working to set up an automated project board to track all PRs that the team was requested for. I suggest that we set the PR's status as "Done" in that project board (which is visible in the PR timeline) as the signal that it was reviewed for security and nothing was found. While if something was found we make at least a blocking review, but might also have to escalate depending on the details.

> Do you have thoughts about how to do security review on core NixOS modules?

Sounds like a good idea to me, it aligns with the team's goals. We should considering adding those.
