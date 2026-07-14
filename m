From: "agarmu" <agarmu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandoc-cli: test lua and server features are enabled by default
Date: Tue, 14 Jul 2026 00:40:17 +0000
Message-ID: <540913.c4964236144@nixpkgs.nixlore.dev>
In-Reply-To: <540913@nixpkgs.nixlore.dev>
References: <540913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540913#issuecomment-4964236144
X-GitHub-Login: agarmu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the starship error was separate, related to linking; a workaround was applied in #540463. Insofar as pandoc not having lua support, I had a build failure for `fend` on recent nixpkgs-unstable with the log pointing to an issue with pandoc; after applying this PR as apatch, the issue seems to be resolved.

Thanks for the good work!
