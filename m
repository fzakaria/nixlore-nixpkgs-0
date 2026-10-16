From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release 26.05] peertube: 8.2.4 -> 8.3.1;
Date: Fri, 16 Oct 2026 15:24:56 +0000
Message-ID: <568218.c6218774169@nixpkgs.nixlore.dev>
In-Reply-To: <568218@nixpkgs.nixlore.dev>
References: <568218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568218#issuecomment-6218774169
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The best approach is to backport security patch to version 8.2 .

There are many patches that don't cleanly apply and it doesn't seem like would be an easy feat.

> Bumping incompatible version in stable should be only last option. But it really depends on whether we are able to find and apply required patch. If not, it will be better to upgrade rather than having insecure version in stable.

> Should we somehow make nixpkgs users aware of the manual migration steps they need to do?

This isn't the first time a manual migration has been required (see [upstream changelog](https://github.com/Chocobozzz/PeerTube/blob/1e499b13d1ef16d1be2b2707b3e09f750764c43f/CHANGELOG.md)). Perhaps in the future we could make this migration automatic on package update, but for now I think it's safe to assume people who already use the service know how to do so.

As such, I suggest we just backport this.
