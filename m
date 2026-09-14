From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.lispy: restore package requirements
Date: Mon, 14 Sep 2026 03:04:07 +0000
Message-ID: <562889.c5658402076@nixpkgs.nixlore.dev>
In-Reply-To: <562889@nixpkgs.nixlore.dev>
References: <562889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562889#issuecomment-5658402076
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/melpa/melpa/blob/master/CONTRIBUTING.org says "Forks of the official repository will not be accepted except in extreme circumstances"

This makes sense since switching to a fork comes with risks, such as security, and should be considered carefully.

> I'm not sure this situation qualifies (since outside nixpkgs you can still install from the official repository as long as you manually `package-install` the missing dependencies)
> [...]
> do you think it's worth asking the maintainer of that fork to send a PR to update the MELPA repo

I think it is worth trying to switch to a fork in MELPA and asking MELPA maintainers for comments since lispy is not actively maintained.

> maybe you know how the MELPA maintainers dealt with this kind of situation in the past

I happened to find one yesterday when working on #562759: [elnode][1].

Some [criterion][2] of switching to a fork is also mentioned there:

> If it turns out that `elnode` is functionally unmaintained and you would be willing to maintain it, then in the absence of a response from the current maintainer within a reasonable amount of time, we'd be happy to point the recipe at your maintained fork.


[1]: https://github.com/melpa/melpa/issues/6184#issuecomment-500090980
[2]: https://github.com/melpa/melpa/issues/6184#issuecomment-498461032
