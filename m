From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types.submoduleWith: add `apply` option
Date: Fri, 05 Jun 2026 16:30:24 +0000
Message-ID: <528474.c4633524320@nixpkgs.nixlore.dev>
In-Reply-To: <528474@nixpkgs.nixlore.dev>
References: <528474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528474#issuecomment-4633524320
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure I'd call that an anti-pattern, although I agree it can introduce footguns.

Canonicalizations are good. Logic for a backcompat also acceptable. More of a use sensibly kind of situation imo.

Wouldn't https://github.com/NixOS/nixpkgs/pull/163601 solve this, with the added benefit of no overhead in the common case of no `apply`?

I haven't really pushed for it because usually option `apply` gets the job done, but if we want this feature, I think it should be general like that.
