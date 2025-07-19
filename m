From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytestCheckHook: reduce parentheses for -m and -k options
Date: Sat, 19 Jul 2025 13:03:55 +0000
Message-ID: <426649.c3092340999@nixpkgs.nixlore.dev>
In-Reply-To: <426649@nixpkgs.nixlore.dev>
References: <426649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426649#issuecomment-3092340999
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, we'd need to do that for each element, right? I don't really want to go that way, we'd need to re-implement concatStringsSep...

Maybe there is a better way. For example, what would happen if we do `(( a ) or ( b )) and not ( c ) and not ( d )`? Maybe padding with spaces already works around the problem, but just an idea, didn't test.
