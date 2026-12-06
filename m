From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lk-jwt-service: migrate to rfc42-style options
Date: Sun, 06 Dec 2026 18:05:31 +0000
Message-ID: <597271.c7462177837@nixpkgs.nixlore.dev>
In-Reply-To: <597271@nixpkgs.nixlore.dev>
References: <597271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597271#issuecomment-7462177837
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A release note might be wanted for this.

I considered it, but only wanted to add one if there was a breaking change, since there will be warnings on evaluation anyhow. Since there won't be a breaking change, I'm not sure this is worth it.

> Nit: It'd be nice to get some asserts for stuff like `LIVEKIT_URL` being set. Otherwise, this LGTM.

That level of knowledge of upstream config is exactly what I wanted to remove with this PR. I briefly thought about adding a build-time check but haven't yet figured out how to.

> Also, of course the failing check needs fixing.

Of course, that's just the fixup commits. Will squash when this is ready otherwise.
