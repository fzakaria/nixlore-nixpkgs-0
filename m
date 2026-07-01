From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sage: requireSageTests defaults to true, forcing sage-tests builds
Date: Wed, 01 Jul 2026 18:01:43 +0000
Message-ID: <536700.c4858711194@nixpkgs.nixlore.dev>
In-Reply-To: <536700@nixpkgs.nixlore.dev>
References: <536700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536700#issuecomment-4858711194
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sage, by its nature, integrates a lot of other packages, and it is crucial to not ship incompatible dependencies. Experienced users can say "OK, I'm fine with a broken Sage" by using the override I mentioned above, but I don't want to ship a silently broken Sage to unsuspecting users. What upstream Sage does to mitigate the dependency problem is to ignore mismatched system packages and build them from source from scratch, which obviously doesn't apply to other distributions, so I'm closing this bug because I believe its framing encourages unproductive discussion.

What I think is much more productive is to report test failures. Some of them are intermittent and annoying, and I feel your pain; I'll be happy to disable noisy tests, as well as filing upstream bugs to make tests more reliable.
