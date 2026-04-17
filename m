From: "Boosted-Bonobo" <Boosted-Bonobo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add XWiki web app
Date: Fri, 17 Apr 2026 12:52:29 +0000
Message-ID: <491912.c4268130420@nixpkgs.nixlore.dev>
In-Reply-To: <491912@nixpkgs.nixlore.dev>
References: <491912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491912#issuecomment-4268130420
X-GitHub-Login: Boosted-Bonobo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Usually they are rebased to not have a bunch of unneeded commits, just as you'd rebase on top of master to resolve the conflicts.
`sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];` can't those java files be [built](https://wiki.nixos.org/wiki/Java) instead?
