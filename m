From: "priegger" <priegger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] factorio: 2.0.76 -> 2.0.77, factorio-experimental: 2.0.76 -> 2.1.8
Date: Sun, 26 Jul 2026 12:28:24 +0000
Message-ID: <545929.c5083466574@nixpkgs.nixlore.dev>
In-Reply-To: <545929@nixpkgs.nixlore.dev>
References: <545929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545929#issuecomment-5083466574
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm mostly interested in having the latest stable version in 26.05. The experimental version will not be up-to-date with this, since there are more merged commits in master and there's also an open PR, so not sure if it makes sense to do the backport like this.

As an alternative, I can
* manually backport all factorio updates in one PR or
* manually backport only the stable update

This here is easiest, so I used the backport label and I'll do the `nixpkgs-review` and some local testing next.
