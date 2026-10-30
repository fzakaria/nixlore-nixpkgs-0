From: "ConnorNelson" <ConnorNelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] z3: 5.1.0 -> 5.3.2
Date: Fri, 30 Oct 2026 00:25:27 +0000
Message-ID: <579961.c6511797874@nixpkgs.nixlore.dev>
In-Reply-To: <579961@nixpkgs.nixlore.dev>
References: <579961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579961#issuecomment-6511797874
X-GitHub-Login: ConnorNelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can tell, this PR does not introduce any new regressions. Everything that fails, is already failing on master.

@numinit Do you have any further thoughts on what would be helpful to get this merged?

I was initially working on some z3 simplifications to make angr maintenance a little bit better, which led me to a few more simplifications (I'm especially happy with the fstar refactor/simplifications) and a couple package upgrades; I hadn't realized you were already working on a z3 bump until after I opened this.
