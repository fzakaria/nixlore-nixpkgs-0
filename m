From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chickenPackages_6.chicken: 6.0.0 -> 6.1.0
Date: Sat, 14 Nov 2026 17:13:12 +0000
Message-ID: <587760.c6881260796@nixpkgs.nixlore.dev>
In-Reply-To: <587760@nixpkgs.nixlore.dev>
References: <587760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587760#issuecomment-6881260796
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

🤔  I wonder if we should modify the bot message if it can be confusing.  I primarily wanted to react to the "no in-tree users" part, as that seemed like a wrong argument.

> Wouldn't the hit on infra be just as bad on staging, but with a greater chance of breaking things?

The hit on staging would be 0 _additional_ rebuilds, because everything gets rebuilt anyway.  (I don't know what you mean by the chance of breaking.)

The aggregation of rebuilds has been the primary motivation why `staging*` exists.  While the number caused just by this PR isn't so huge by itself (and thus it's not really a big deal), we merge hundreds of PRs daily on average, so only a tiny fraction of them can afford to cause on the order of a thousand rebuilds, I'd say.
