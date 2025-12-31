From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] librewolf-bin-unwrapped: adopt, bump
Date: Wed, 31 Dec 2025 22:29:01 +0000
Message-ID: <475582.c3702977779@nixpkgs.nixlore.dev>
In-Reply-To: <475582@nixpkgs.nixlore.dev>
References: <475582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475582#issuecomment-3702977779
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the history of librewolf:
* https://github.com/NixOS/nixpkgs/pull/471511 was merged ~3.5 days after the PR was created, which was already 7 days after the 146.0-1 release
* https://github.com/NixOS/nixpkgs/pull/464705 was even reliant on the r-ryantm bot to create the PR, and that also took 3 days after release + 2 more days for a committer to review

So clearly having a committer as a maintainer does not speed up merges post-release, and delays security releases for users for up to a week, or even longer.

Since @notashelf and I are far more active on github, and given that the PR https://github.com/NixOS/nixpkgs/pull/464467 was also created by r-ryantm on the same day as the non-bin PR for the same version, **we should be able to get an even faster merging schedule than `librewolf-unwrapped` itself.**

To be more objective, an absolute threshold should be set for these kinds of security-critical packages, and if committers are not merging the updates within a reasonable timeline, that calls into question the benefits of this policy, especially for a non-source build as in this case.
