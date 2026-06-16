From: "Ghastrum" <Ghastrum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetch: init at 2.1.0
Date: Tue, 16 Jun 2026 13:47:45 +0000
Message-ID: <532310.c4719451127@nixpkgs.nixlore.dev>
In-Reply-To: <532310@nixpkgs.nixlore.dev>
References: <532310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532310#issuecomment-4719451127
X-GitHub-Login: Ghastrum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Welcome to nixpkgs!
>
> Make sure to check out the commit message guidelines: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions
>
> Namely in your case, the commit adding the package should be titled `fetch: init at <version>` As your second commit immediately updates the package, it's a little tidier if you could squash those commits into a single commit.
>
> Additionally, we try to keep nixpkgs evaluation intact for every commit that lands in master. In your case, you are adding your maintainers-list entry _after_ already using it in the package.
>
> In order to fix this, you may use `git rebase --interactive`, to move the last commit to the top and then squash the other two commits.

Should be good now! First time making a PR with a huge repo, sorry for my mistakes, hope it's all good now!
