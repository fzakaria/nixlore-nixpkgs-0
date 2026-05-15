From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `-fobject-determinism` is enabled by default in the generic Haskell package builder
Date: Fri, 15 May 2026 20:17:03 +0000
Message-ID: <517443.c4463222230@nixpkgs.nixlore.dev>
In-Reply-To: <517443@nixpkgs.nixlore.dev>
References: <517443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517443#issuecomment-4463222230
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should not pass in flags contradictory to Cabal defaults on behalf of the user, so this flag should be removed.

This is a non-argument. We're just not bound to Cabal's defaults at all.

> experimental

Food for thought for everyone:
- If nobody uses experimental features, they won't get big exposure and will mature much slower - upstream can't fix issues with them.
- We enabled them for GHC 9.12, which *was and still is **not** the default version in Nixpkgs*.
- Us enabling the flag made you find a problem with it. Perfect - that's *exactly* what is supposed to happen.

Now, what is not supposed to happen here is: Blaming this on enabling the flag. This is a bug in GHC and should be treated and reported as such. To be honest...

> Give me time to get a minimal reproduction of the GHC panic.

... this is insulting in a way. You did not consider it a priority to report the bug with a minimal reproducer upstream for GHC *first*, before complaining here?

Once the bug report for GHC is out there is room to discuss if and what could be done in Nixpkgs to work around it, for example. But this...
