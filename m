From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl,curlMinimal: refactor
Date: Fri, 04 Sep 2026 20:12:25 +0000
Message-ID: <559058.r5117354381@nixpkgs.nixlore.dev>
In-Reply-To: <559058@nixpkgs.nixlore.dev>
References: <559058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559058#pullrequestreview-5117354381
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agree no derivation changes, and -- unsurprisingly, given I suggested this -- I think the change means the package definitions make more sense.  I'm not personally a fan of the ad hoc flags, though; I'd rather maintain the previous style of having the definitions that use overrides being explicit about what they want. But that's not a strong opinion, and I don't think it should block merging.
