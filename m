From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davis: 5.2.0 -> 5.3.0
Date: Sat, 20 Dec 2025 20:07:19 +0000
Message-ID: <457476.c3678077761@nixpkgs.nixlore.dev>
In-Reply-To: <457476@nixpkgs.nixlore.dev>
References: <457476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457476#issuecomment-3678077761
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How did the hash change?

There's a detailed explanation [given here](https://github.com/NixOS/nixpkgs/pull/471221#issuecomment-3661702136) of how this can happen in general (grain of salt: maybe you already knew all of this or it doesn't apply here).

In this specific case: @ameertaweel I'm not getting a hit for this on cache.nixos.org, so I can't diff the old version of the src and the current src to see why the hash is mismatched. But, it feels likely that the source behind the tag changed? This seems like a surprisingly common event: https://github.com/NixOS/nixpkgs/issues/471498, https://github.com/NixOS/nixpkgs/pull/471221. I'm really not sure how else it could have happened...

Any chance you have the source cached from when it did build? If so, you might be able to diff the sources and confirm whether or not they were changed.

> How did CI pass?

Assuming the source behind the tag changed: maybe it ran before that change happened?
