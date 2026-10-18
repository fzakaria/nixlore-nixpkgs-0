From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers: remove benaryorg
Date: Sun, 18 Oct 2026 06:46:39 +0000
Message-ID: <574904.c6246721176@nixpkgs.nixlore.dev>
In-Reply-To: <574904@nixpkgs.nixlore.dev>
References: <574904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574904#issuecomment-6246721176
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would you be up to collaborating on the `ceph` nix package in a non-Github way, e.g. in an automatically pulling fork on a forge of your choice?

The short reply is: yes. I'd be up for collaborating to the extent possible. However I do foresee issues in relation to not being able to read the issue tracker or see other PRs, and all the trouble that comes from not being able to correlate such information (as opposed to just writing code and getting it merged).

Long Reply
I think the primary issue lies with GitHub not just being used for the code hosting.
While I'm already used to having a mirror of *nixpkgs* (and other dependencies), that isn't really enough to *maintain* something all too well.
There is the possibility of subscribing to the entire repository for notifications and using email to participate, but that doesn't quite work for CI runners (the output of which is important to know what exactly failed), or to use some of the features like the reviews, which are part of the workflow (i.e. the approval label attached to this PR at this very moment for instance).

On the other hand, if you're talking about a kernel.org style workflow of having separate trees and having an occasional pull from an external tree of mine into yours, with you then taking care of the pull request from yours into upstream *nixpkgs* etc., that would probably work and I'd be up for that.
Given my chronic low-capacity though, I'm not sure the additional effort would ultimately be worth it.

It seems like right this instant, the AS8075 address is returned exceedingly rarely, and github.com A records have a TTL of only 60 seconds.
At this point it is a major inconvenience.
Two days ago I was either getting very unlucky in terms of randomness, or the ratio was much higher on the AS8075 IP (which could've been an acute change, a caching thing, or maybe an actual error on the GitHub side of things).
Either way, quoting the potentially stale [response to last year's steering committee election](https://redirect.github.com/NixOS/SC-election-2025/issues/326#issuecomment-3342091637) it does seem likely enough that "[GitHub becoming] a direct subordinate of Microsoft's CoreAI division" will make this inevitable sooner or later.
The idea of not being able to look up the issue trackers of software that I am actively using does scare me as it directly impacts the trust I have in the software I'm using every day.
Heck, even while I write this, the page occasionally shows the "Merge status cannot be loaded" banner.
And that's really the thing; I don't see myself being able to really help a project if I can't open the issue tracker.
