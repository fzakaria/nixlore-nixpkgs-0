From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "gnupg25: init at 2.5.24"
Date: Sat, 05 Dec 2026 15:16:44 +0000
Message-ID: <597953.c7440277203@nixpkgs.nixlore.dev>
In-Reply-To: <597953@nixpkgs.nixlore.dev>
References: <597953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597953#issuecomment-7440277203
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The discussion that is unfinished is the package's design that you just merged, I'd appreciate if you didn't close and delete branches without further discussion. The https://github.com/NixOS/nixpkgs/pull/515601 effort has been undergoing for a year and you decided to sidestep while not being an area maintainer, while ignoring past practices (mentioned in https://github.com/NixOS/nixpkgs/pull/435641#issuecomment-4322959194).

Here's the timeline as I see it:

- 04/12 12:06: #597475 was opened declaring it supersedes a PR, hours after the author of #515601 said he was moving it to 2.5.24.
- 04/12 18:39 @stigtsp closed as duplicate and you reopened it on the grounds that it is not a literal duplicate. This is true, it is also a second implementation of the same package competing with one that has had 9 months of review. You declined to take on the maintainer load in that area and just wanted to have your own solution without any further coordination.
- 05/12 13:00 @dstremur has published the 2.5.24 rebase in #515601, it was green at 13:12. @stigtsp said he would merge it.
- 05/12 13:57 #597475 is merged by its own author, 45 minutes later, while the reviewed alternative was ready. At 14:04, you were already opening up follow up to fix regressions.

As you know, Nixpkgs is a social project and it expect you to work with the maintainers and not against them. It seems to me that you are alone pushing forward what you think is good while not compromising with anyone in the maintenance area. `gnupg` has a special context for ecosystem interop reasons, this is why we consult maintainers of an area and not bypass them.

You can certainly disagree with that and win your arguments on merits, but you have self merged a security-relevant package, you closed the revert of your self merge. It seems to me that you are resolving the disagreement by queue positions and using your privileges on GitHub and you did not this only once but twice.

I would like to enact the following actions:

1. Let's have this revert in this nixpkgs to bring back the status quo and stop the harm. You can depend on this package for your own overlay if you have a critical need.
2. Let's land the PR that had 9 months of review and work and is officially ready.

Note this case has been discussed with the newly established Nixpkgs core team and the security team.
