From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.envisage: 7.0.4 -> 7.0.4-unstable-2026-07-07
Date: Thu, 16 Jul 2026 08:29:18 +0000
Message-ID: <542357.c4989771058@nixpkgs.nixlore.dev>
In-Reply-To: <542357@nixpkgs.nixlore.dev>
References: <542357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542357#issuecomment-4989771058
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > In particular, we need the fix at [enthought/envisage#600](https://github.com/enthought/envisage/pull/600).
> 
> Why not use `fetchpatch`?

Honestly, I went with the first option that occurred to me. Given there aren't any other worrying changes, I'd prefer the version bump as (a) it makes it more obvious that there's a change and (b) it means we don't have to remove the patch when we bump to a version that contains this change.
