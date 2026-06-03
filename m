From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] biff: rename to bttf, init at 0.1.4
Date: Wed, 03 Jun 2026 13:14:46 +0000
Message-ID: <525261.c4612693490@nixpkgs.nixlore.dev>
In-Reply-To: <525261@nixpkgs.nixlore.dev>
References: <525261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525261#issuecomment-4612693490
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Shouldn't this be two commits?
> > One dropping biff and one initialising bttf?
> 
> Then we are back at square one. That was my initial Approach: first add bttf, later retire biff.
> 
> Then you asked to do both in one step. (Which makes totally sense!)
> 
> So looking at prior art, direct package renames via alias are normally one PR and one Commit.
> 
> Module renames are normally split up in several steps and commits within one PR.
> 
> If required, i can split it up again into one PR with multiple Commits.
> 
> But if agreeable i would stick with the least minimal impact on commit history for one logical action/unit.

Same content, but two commits
