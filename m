From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNavidromeGoPlugin: fix: pass args properly
Date: Mon, 05 Oct 2026 12:14:17 +0000
Message-ID: <569965.c5994223138@nixpkgs.nixlore.dev>
In-Reply-To: <569965@nixpkgs.nixlore.dev>
References: <569965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569965#issuecomment-5994223138
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @Myzel394 let’s pull that commit into this PR as this pr is made to solve that specific problem.
> 
> Do you have merge permissions? Otherwise I'd rather create a separate PR to keep it clean

No, but why would that matter? We’d need merge permissions on 2 PRs (this and the next) or just one (this).
Additionally introducing a change to the builder without a use of the change seems risky as we might discover an issue once we actually use it. I’m unclear on why we’d want these separate.
