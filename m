From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-26.05] zensical: 0.0.43 -> 0.0.51
Date: Mon, 03 Aug 2026 19:24:12 +0000
Message-ID: <546393.c5170770237@nixpkgs.nixlore.dev>
In-Reply-To: <546393@nixpkgs.nixlore.dev>
References: <546393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546393#issuecomment-5170770237
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I made this backport because I was affected [by a bug](https://github.com/zensical/zensical/issues/708) that was fixed in one of the later versions

Thanks. How significant is this bug and how likely is it to affect other users? If the software is not usable in its current state on stable for a significant portion of users due to bugs like this, that would be a reason to update it – even if it was breaking.

> As the package maintainer of zensical also previously approved this I don't really see why you are asking for an extended justification here and block the PR.

Because this is stable, not unstable. In unstable, a new upstream release is sufficient reason for making a (potentially breaking) change. Stable is defined by the lack of that policy; requiring sufficient specific reason when (potentially) breaking users. Here we generally prefer to keep known defects to changing something a user expected to remain as-is.

Upstream actively "advancing their roadmap" is sufficient reason to update the package on unstable but not on stable. Significant feature work is also likely to be breaking; a contraindication for backporting even.

> it does look like zensical [did ship way more bug fixes than added a new features](https://github.com/zensical/zensical/releases), so the probability of a change to user-observed behavior is low.

Thanks, this is the sort of Signal I'm looking for.

However, what you linked is merely the newest release while this backports a number of releases too. Skimming the release notes for those mentions significant feature work aswell as UI updates in some of them. Do all these updates together significantly alter the user-visible effect of using the package? I don't use this package, so I require your judgement here.
