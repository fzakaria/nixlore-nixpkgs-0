From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] build-support/php: drop unused `moreutils` dependency
Date: Wed, 16 Jul 2025 15:46:43 +0000
Message-ID: <425760.c3079222184@nixpkgs.nixlore.dev>
In-Reply-To: <425760@nixpkgs.nixlore.dev>
References: <425760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425760#issuecomment-3079222184
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Merging this PR won't resolve #424426. ~Suggest you~ I edited that out.
> 
> Why this PR is not resolving #424426? Can you develop a bit? If we remove the unused dependency within this PR, why wouldn't it be working now? What's left?

The issue repros with building `pkgsCross.riscv64.moreutils`, which still doesn't build after this PR, right? Did I misunderstand the issue?
