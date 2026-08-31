From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: Add comment explaining expiration date
Date: Mon, 31 Aug 2026 05:56:49 +0000
Message-ID: <558172.c5474353609@nixpkgs.nixlore.dev>
In-Reply-To: <558172@nixpkgs.nixlore.dev>
References: <558172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558172#issuecomment-5474353609
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I noticed there was a SOURCE_DATE_EPOCH without explanation, so I'm adding a comment explaining the purpose.
> 
> That's not what it's for, it's used for reproducibility as per https://reproducible-builds.org/docs/source-date-epoch/, it just happens to be repurposed by the signal upstream to enforce that any builds will expire 90 days after the source-changed date. We in turn set that to match the upstream release date via
> 
> https://github.com/NixOS/nixpkgs/blob/d54c1af4af30728853c1387bddb8c180fd4beee9/pkgs/by-name/si/signal-desktop/update.sh#L12-L17
> 
> https://github.com/NixOS/nixpkgs/blob/d54c1af4af30728853c1387bddb8c180fd4beee9/pkgs/by-name/si/signal-desktop/update.sh#L32

huh, TIL that the variable needs to be the datetime of the source code, not just any date.
