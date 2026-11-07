From: "sg-qwt" <sg-qwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave, brave-origin: drop
Date: Sat, 07 Nov 2026 10:47:09 +0000
Message-ID: <582838.c6705807626@nixpkgs.nixlore.dev>
In-Reply-To: <582838@nixpkgs.nixlore.dev>
References: <582838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582838#issuecomment-6705807626
X-GitHub-Login: sg-qwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Again, it was already violating the rules around browsers.
> 
> Code is malleable. This can get added back at any time when the browser requirements of a committer are met.

"Any security-critical fast-moving package such as Chrome or Firefox (or their forks) must have at least one committer among the maintainers, who actively reviews, merges and backports updates. This ensures no critical fixes are delayed unnecessarily, endangering unsuspecting users."

How about assess actual security-update latency **rather than treating missing committer status alone as proof of unsafe maintenance**?

Could you explain why immediate removal was considered necessary, **rather than first notifying the maintainers and giving them a deadline to recruit a committer**? The PR was merged roughly an hour after opening, despite active maintenance and recent updates being merged promptly. **What concrete security-update failures justified that urgency?** **Why not directly addresses the policy’s concern instead of discarding the package?**

https://github.com/NixOS/nixpkgs/pull/531706/
LibreWolf was marked insecure—not deleted—because it lacked an active committer, was marking Brave insecure temporarily considered, as with LibreWolf?

What concrete difference justified the more drastic response? **It is difficult to understand this as a predictable application of the security policy rather than a discretionary decision to remove Brave.**
