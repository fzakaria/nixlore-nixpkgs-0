From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: drop gm6k
Date: Tue, 02 Sep 2025 00:56:41 +0000
Message-ID: <437082.c3243481453@nixpkgs.nixlore.dev>
In-Reply-To: <437082@nixpkgs.nixlore.dev>
References: <437082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437082#issuecomment-3243481453
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you'd like to stay a maintainer, please respond within a week, according to the guidelines.

I already said so. Apparently, for other maintainers, this is sufficient (https://github.com/NixOS/nixpkgs/pull/422990), so I request to close this PR again.

> It would also be great to let us know _how_ you intend to actively maintain your packages despite the inability to be requested for review from CI.

As far as I can see, the stated "inability" is largely caused by community members who repeatedly block PRs (https://github.com/NixOS/ofborg/pull/665, https://github.com/NixOS/nixpkgs/pull/437407) that would improve the current vendor-locked-in situation regarding pinging. So, the more accurate wording would be "despite a part of the community refusing to request reviews from you".

This community issue would be worth resolving. Anyhow, until this happens, I can also poll the issue/PR tracker to find relevant threads.

> > [minetest-mapserver] Did you expect me to ACK them all?
> 
> Yes.
>

Ok, I will keep this in mind. Anyhow, in this case, I checked my communication for pings both on `luci-go` and `minetest-mapserver` you mentioned. The first occurrence of something that could be considered a maintainer ping is your message from August 26th. I responded within less than a week, noticing that `minetest-mapserver` looks fine and providing a fix for `luci-go`. So, my maintainer obligations according to the documentation are obviously met.

> > Still, I'll have a look now since you seem to need a newer version.
> 
> I don't. The fact that this is broken for months without anybody noticing probably means this package is _unused_. So a viable option might also be to drop the package. Especially since you're saying it's actually only useful as a dependency? In that case, if there's no in-tree user, there's no justification to keep it, I think.
>

It contains at least `cipd`, a binary which is currently used by other packages which download it as a binary blob. Maybe there are other cases I'm not aware of. So, I'd argue it's useful to improve the source provenance situation to the benefit of security-constrained environments.

> I do so whenever I encounter an inactive maintainer. In this case, I came here via running the script in #437078.
> 

The script doesn't seem to contain any logic that could be possibly useful to determine maintainer inactivity. It's likely that the approach leads to a biased outcome.

> > Obviously I'm not the maintainer, but...where's the reported issue for it? Or generally how would a maintainer know?
> 
> I think the general assumption today is that a maintainer has a higher likelihood of _using_ their own packages and thus would eventually notice the package breaking.
>

I did. I just didn't use it on the current git master before you pinged me. That's what communication is for.

> > After pinging a maintainer and failing to receive a response, the documented process (https://github.com/NixOS/nixpkgs/tree/master/maintainers#how-to-lose-maintainer-status) is to file a PR to remove the maintainer from the given package. I don't think a bulk approach is even intended.
> 
> Interesting, I see what you mean. The text is indeed written specifically for _a_ package. We are living it differently for quite a while already, so this just means that the contribution guidelines need better wording.

The mere fact that the maintainer documentation hasn't been followed by some does not suffice to assume it should be changed. I'm not even sure the "ad hominem" approach you seem to suggest would have any advantages. The goal should be to have, for each package, an accurate view of whether it's maintained and who can be contacted in case of changes/breakage/anything, shouldn't it?
