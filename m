From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Merge haskell-updates into staging-next or master
Date: Thu, 28 Aug 2025 07:06:10 +0000
Message-ID: <427145.c3232214276@nixpkgs.nixlore.dev>
In-Reply-To: <427145@nixpkgs.nixlore.dev>
References: <427145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427145#issuecomment-3232214276
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since we would need to trigger the bigger rebuild manually before merging anyway, we could also look at staging-next when we're ready to merge and do one of:
- If staging-next is close to ready, merge haskell-updates into staging-next and let the rebuilds happen there.
- If staging-next is nowhere near, run the bigger build on haskell-updates directly and merge it into master.

Does that make sense?
