From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: load a potential system wide git config file
Date: Tue, 24 Nov 2026 16:45:49 +0000
Message-ID: <579716.c7138168773@nixpkgs.nixlore.dev>
In-Reply-To: <579716@nixpkgs.nixlore.dev>
References: <579716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579716#issuecomment-7138168773
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How is this a breaking change?

it's skirting the line between bug fix and breaking change. currenlty git is broken so when users upgrade their config starts reading `/etc/gitconfig` and the behaviour of git changes. either way you look at it, it is still worth a callout in the changelog so that end users are aware. git is a very core pacakge many people depened on

> What discussion are you talking about? I wrote this on my own trying to fix my configuration on nix-darwin.

Same! I created #571580 as I was facing the same issue as #93784 . I made the changes based off of this thread between git and apple devs. I think it would be worth including as context ::

- https://lore.kernel.org/git/63687F17-1BC5-40B4-9708-EACFFEEFCB57@apple.com/
- https://lore.kernel.org/git/xmqqzhrg3dnv.fsf@gitster-ct.c.googlers.com/
