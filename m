From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] asciidoctor-with-extensions: 2.0.23 -> 2.0.26
Date: Wed, 26 Nov 2025 08:28:29 +0000
Message-ID: <464714.c3580091751@nixpkgs.nixlore.dev>
In-Reply-To: <464714@nixpkgs.nixlore.dev>
References: <464714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464714#issuecomment-3580091751
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Anyway, I was wondering if you happen to have an idea as to why the extension is acting so different on this release branch and the master branch.
> 
> Even more surprising to me is that it still builds on release-25.05, even now, despite the files being the same as they were when they were removed. I ended up running a bisect: It was broken on master by something in this merge: [15ed8f7](https://github.com/NixOS/nixpkgs/commit/15ed8f7638116135ac9d3bd4353c482e7c539e0f). [...] Bisect tells me, on both x86_64-linux and aarch64-linux, that [e2b11cb](https://github.com/NixOS/nixpkgs/commit/e2b11cbf5a3acb5e5dfaec95bb0c41b4ad160763) is to blame. That seems implausible?

That's very interesting... I think it's not critical for us to fully figure it out.

> > Also I was wondering why do you make an effort for the 25.05 release when soon it will become obsolete in favor of 25.11.
> 
> Just because this PR contains security updates for dependencies.

That's a good reason to merge this PR as is - this branch will become stale anyway in a few months from now. I'm sure we won't break anything :).
