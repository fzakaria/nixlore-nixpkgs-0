From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] codex: add voice support
Date: Sat, 10 Oct 2026 10:03:00 +0000
Message-ID: <566925.r5478510914@nixpkgs.nixlore.dev>
In-Reply-To: <566925@nixpkgs.nixlore.dev>
References: <566925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566925#pullrequestreview-5478510914
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

In that case the implementation is ok for me. I think, we can gradually improve if we see that something can be solved differently.

The only thing I would change: split the change into two commits: One commit that enables the daemon (first two commits). Then the other one with voice support (rest).
