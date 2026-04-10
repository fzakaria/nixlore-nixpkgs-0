From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler.ghc{9102,9122}: drop
Date: Fri, 10 Apr 2026 08:48:29 +0000
Message-ID: <439323.c4222326508@nixpkgs.nixlore.dev>
In-Reply-To: <439323@nixpkgs.nixlore.dev>
References: <439323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439323#issuecomment-4222326508
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems to me that we should review before branch off which compilers from 9.10/9.12 we can drop.

Next branch off coming up in a month or so - therefore picking up the discussion again. Kept the drop for 9.10.2 and added the drop for GHC 9.12.2 as well. These are the minor version drops we should do right now according to the GHC Deprecation Policy.

The only major version that could be dropped according to the policy would still be 9.4. The 9.6+ TH problem is solved now, but I guess we'll still want to keep 9.4 for cross-compiling reasons.
