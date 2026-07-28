From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-rebuild-ng: introduce option to use `nom`
Date: Tue, 28 Jul 2026 15:27:46 +0000
Message-ID: <546382.c5106155379@nixpkgs.nixlore.dev>
In-Reply-To: <546382@nixpkgs.nixlore.dev>
References: <546382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546382#issuecomment-5106155379
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I guess there is prior art from `nixpkgs-review` for this.

> `nixpkgs-review` is much less critical than `nixos-rebuild` though.

I disagree about the criticality levels entirely -- like @maralorn, I too think they're on the same level -- and yes, the sort of [progressive enhancement](https://en.wikipedia.org/wiki/Progressive_enhancement) that `nixpkgs-review` does is, I think, the best choice.

That said, I'd rather ship something that makes the rebuild visualization situation materially better, and I do like the NixOS option. I'll update the PR with that.
