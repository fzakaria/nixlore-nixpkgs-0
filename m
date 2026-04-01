From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage LTS 24.34 -> LTS 24.36
Date: Wed, 01 Apr 2026 09:41:11 +0000
Message-ID: <504509.c4168836665@nixpkgs.nixlore.dev>
In-Reply-To: <504509@nixpkgs.nixlore.dev>
References: <504509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504509#issuecomment-4168836665
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It doesn't feel like we are gaining much with continuing to bump LTS while we probably do want newer versions of pandoc etc. rather sooner than later (though 9.12 default for 26.05 doesn't seem doable anymore).

Well, if we won't make 26.05 with Nightly, then there's an argument to make to keep bumping LTS until haskell-updates can't make it to 26.05 anymore - since this will be stuff that 26.05 will stick with for half a year. `staging` branch-off will be on 2026-05-11, so we could possibly get this and one more cycle in.

Just a suggestion, I'm not set on that. I'd be fine with doing Nightly with the next cycle after this PR, too.
