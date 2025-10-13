From: "monk3yd" <monk3yd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: add monk3yd
Date: Mon, 13 Oct 2025 06:57:03 +0000
Message-ID: <451534.c3396100071@nixpkgs.nixlore.dev>
In-Reply-To: <451534@nixpkgs.nixlore.dev>
References: <451534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451534#issuecomment-3396100071
X-GitHub-Login: monk3yd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's a lot to unpack, and you submitted a lot too, so I'm gonna write it once:
> 
>     0. **_Please_**, read the contributing docs on title conventions and commit hygiene.
> 
>     1. (non-blocking) Do not rewrite the given template, its checklist is important both for us, reviewers (we see what you have done), and you, the contributor (as a self-check). Something doesn't apply to your submission? Don't remove it, leave it unchecked.
> 
>     2. (hygiene, IMPORTANT) Title conventions apply to both commits and PRs (see any other PR as an example). You got some commit titles correct in one of your PRs (I haven't looked thoroughly), rename the PRs accordingly.
> 
>     3. (hygiene) Do not add a maintainer entry in a separate PR. You must've misinterpreted the (non sic) "If you have no maintainer entry, add it in a separate commit" line, but commit means commit, not PR. If it doesn't ask you to open a separate PR, don't.
> 
> 
>     * Instead, rebase the maintainer commit to every PR branch of yours (just for the sake of successful evaluation). When one of them gets merged, remove that commit from the rest and rebase on a fresher `master` commit.
> 
> 
>     4. Do some of the submitted packages depend on one another (I haven't looked)? If so, they must be submitted in a single PR (one again, keep the commit order correct).

Thanks you so much for your time and feedback, I'll try and fix everything accordingly!
