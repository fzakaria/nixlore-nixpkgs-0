From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stack: requires Cabal < 3.12
Date: Mon, 15 Sep 2025 12:49:49 +0000
Message-ID: <443130.c3292016972@nixpkgs.nixlore.dev>
In-Reply-To: <443130@nixpkgs.nixlore.dev>
References: <443130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443130#issuecomment-3292016972
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess, now that we have the patch already, it makes sense to do it this way. The less we require older GHC versions, the easier it will be to drop them eventually. Now for GHC 9.8 that's still a while, and surely the override will be gone by then - but if we don't need to go backwards...
