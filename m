From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.attrsets.mergeAttrsList: small arithmetic performance improvements
Date: Sat, 06 Jun 2026 18:34:53 +0000
Message-ID: <528677.r4443542715@nixpkgs.nixlore.dev>
In-Reply-To: <528677@nixpkgs.nixlore.dev>
References: <528677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528677#pullrequestreview-4443542715
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Lgtm.

I'm a bit worried about the test suite, since it contains only merge tests with 2 or 4 elements.
I manually confirmed now that uneven lists also preserve semantics. (As expected, but always good to run an extra test)

Reviewed-by: hsjobeki <hsjobeki@users.noreply.github.com>
