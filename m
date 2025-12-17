From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-25.11] prmers: init at 4.15.35-alpha
Date: Wed, 17 Dec 2025 19:36:50 +0000
Message-ID: <470814.c3666861422@nixpkgs.nixlore.dev>
In-Reply-To: <470814@nixpkgs.nixlore.dev>
References: <470814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470814#issuecomment-3666861422
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not a bug, but the bot always checks the target branch. Since this is a backport of a new package, the maintainer list on the target branch doesn't have that information, yet. The next backport for a regular change to this package will work with the merge-bot.
