From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub2: refactor platforms logic, avoid abusing `meta.broken`
Date: Sun, 03 Aug 2025 16:44:44 +0000
Message-ID: <428878.r3082251160@nixpkgs.nixlore.dev>
In-Reply-To: <428878@nixpkgs.nixlore.dev>
References: <428878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428878#pullrequestreview-3082251160
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> Do you think we should give loud, early assertion failures if they do not harm CI?

I think using asserts for this purpose is fine, actually. The problem with "asserts should not be hit in CI" is not so much with these asserts themselves, but more with the fact that if we hit them, we'd let CI produce invalid combinations of arguments.

So yes, I'm fine with moving these back to asserts, if we're not hitting them.

Reviewed-by: wolfgangwalther <wolfgangwalther@users.noreply.github.com>
