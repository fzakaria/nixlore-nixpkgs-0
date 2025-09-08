From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maintainers/scripts/haskell/exclude.nu: init
Date: Mon, 08 Sep 2025 19:01:43 +0000
Message-ID: <441204.c3267556089@nixpkgs.nixlore.dev>
In-Reply-To: <441204@nixpkgs.nixlore.dev>
References: <441204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441204#issuecomment-3267556089
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh, the backport is because of the CI thing. I’d sort of prefer a local workaround to that, though.

Yeah, will only keep the `ci/` folder the same, everything else won't be backported.

> I’m curious what happens if you run `unbreak.nu` and mark things broken until fixed point.

Unbreak goes the other way. But we do have `mark-broken.sh` which is run at the end of every cycle. So there is not much to gain here - all the packages that fail to build but are not marked broken at this time, have regressed as part of the update to GHC 9.10. So these are still under investigation.
