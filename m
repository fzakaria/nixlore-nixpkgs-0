From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luastatus: fix build with cmake4
Date: Tue, 04 Nov 2025 18:49:52 +0000
Message-ID: <454511.c3487558926@nixpkgs.nixlore.dev>
In-Reply-To: <454511@nixpkgs.nixlore.dev>
References: <454511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454511#issuecomment-3487558926
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, upstream has a fix commit in [shdown/luastatus@cbbf8a1](https://github.com/shdown/luastatus/commit/cbbf8a103cf6893489f425c28d0dd9c34b2c5aff), and imo we should prefer upstream fixes if they are already upstream. That said: the patch here is trivial and does work, so i see no big issue with doing this.

@LordGrimmauld I didn't use upstream patch because the commit compatible to our version minimum have other changes that I'm not 100% sure are fine with our build: https://github.com/shdown/luastatus/commit/5c5076ecbec4c1ef0c0ef3a626c6d8805e2185e7

I'm definitely okay with patching it if those should be fine, I was unsure so I used substituteInPlace as it was a trivial fix for this package.
