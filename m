From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recursiveGetAttrsetWithJqPrefix: fix top level values
Date: Sat, 16 Aug 2025 11:13:54 +0000
Message-ID: <434171.r3125815192@nixpkgs.nixlore.dev>
In-Reply-To: <434171@nixpkgs.nixlore.dev>
References: <434171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434171#pullrequestreview-3125815192
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The implementation looks good.

I guess the intended use case is the same as `configFile`, which is a bit weird to me.  However, the implementation is simple and easy to understand, so I do not mind supporting that use case.

I tested it with NixOS tests for `nginx-sso`, `glance` and `scrutiny`.

---

I will merge this in a few days if Yinfeng has no other opinion.

Reviewed-by: jian-lin <jian-lin@users.noreply.github.com>
