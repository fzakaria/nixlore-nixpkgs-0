From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] backintime-common: migrate to by-name
Date: Fri, 13 Mar 2026 03:14:33 +0000
Message-ID: <485106.c4052206812@nixpkgs.nixlore.dev>
In-Reply-To: <485106@nixpkgs.nixlore.dev>
References: <485106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485106#issuecomment-4052206812
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@guylamar2006 why wasn't I notified? As I mentioned in https://github.com/NixOS/nixpkgs/pull/479513#issuecomment-3892318104, I would have liked these changes with something non-cosmetic. Also, the nits in https://github.com/NixOS/nixpkgs/pull/479513 don't even show up here! (I have included it in the bump to 1.6.1 https://github.com/NixOS/nixpkgs/pull/499443, which ended up being fairly involved.)

I don't appreciate you going behind my back like this, especially because you had already opened https://github.com/NixOS/nixpkgs/pull/479513 with these _exact changes before_ (I assume, from reading the description), which for some reason were removed, leaving only some trivial nits, and then open _this_ PR (with the nits forgotten). I would have approved this PR if you pinged me since there were no rebuilds, but for some reason I was not pinged (even automatically, which is strange).

If it was just me it'd be one thing, but this is part of a pattern of behavior of rapidly opening and closing PRs, wasting the time of all the maintainers involved, e.g. https://github.com/NixOS/nixpkgs/pull/484768#issuecomment-3812319461, https://github.com/NixOS/nixpkgs/pull/484768#issuecomment-3821188454, https://github.com/NixOS/nixpkgs/pull/486023#issuecomment-3833018599, https://github.com/NixOS/nixpkgs/pull/486023#issuecomment-3842256529, https://github.com/NixOS/nixpkgs/pull/485152, https://github.com/NixOS/nixpkgs/pull/483404, https://github.com/NixOS/nixpkgs/pull/485436, https://github.com/NixOS/nixpkgs/pull/487654. (I have only included those with maintainer interaction; there are more PRs opened and then closed shortly after for no given or discernible reason. Some of these PRs say "superseded by ..." but the PR that is supposedly superseding has (1) been opened by you, (2) has not even been merged, and (3) it is unclear _why_ the new PR needs to replace the old one, i.e. with a bit of foresight you could have _started_ with the new PR.) 

This does not look like a good-faith effort to contribute to nixpkgs. (e.g. you could have realized this package is actually broken if you had ran it (https://github.com/NixOS/nixpkgs/issues/499012), it is not too tricky to fix, and I would have greatly appreciated this.) Instead you are opening hundreds of trivial PRs and not engaging with the maintainers after the slightest friction. What is all this churn for, exactly?
