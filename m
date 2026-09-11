From: "Go08er" <Go08er@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_zen: remove
Date: Fri, 11 Sep 2026 21:01:33 +0000
Message-ID: <562012.c5640587748@nixpkgs.nixlore.dev>
In-Reply-To: <562012@nixpkgs.nixlore.dev>
References: <562012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562012#issuecomment-5640587748
X-GitHub-Login: Go08er
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The maintenance concern is fair. There was nearly a three-week gap between
r-ryantm updates recently.

That said, zen is an established desktop-focused kernel with real users, and
Arch ships it in [Extra](https://archlinux.org/packages/extra/x86_64/linux-zen/).
I'd rather see it picked up than dropped.

@eljamm @Atemu — you've kept `linux_xanmod` current with hand-rolled updates,
which is roughly what zen needs. Would either of you be willing to co-maintain
it, or know someone who might be?

If nobody has stepped up within two weeks, I won't object to removal.
