From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/PULL_REQUEST_TEMPLATE: shorten inline comments
Date: Fri, 18 Jul 2025 19:38:41 +0000
Message-ID: <426309.rc2216808625@nixpkgs.nixlore.dev>
In-Reply-To: <426309.rc2215268914@nixpkgs.nixlore.dev>
References: <426309@nixpkgs.nixlore.dev> <426309.rc2215268914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426309#discussion_r2216808625
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
> @@ -1,21 +1,18 @@
> 
>  <!--
> -^ Please summarise the changes you have done and explain why they are necessary here ^
> -
> -For package updates please link to a changelog or describe changes, this helps your fellow maintainers discover breaking updates.
> -For new packages please briefly describe the package or provide a link to its homepage.
> +Please summarise your changes and explain why they are necessary here.

> We can also solve that via CI and automation. We want some basic commit message validation anyway. I plan to extend `ci/github-script/commits.js` with that, because it works on the commit structure of a PR anyway.
> — https://github.com/NixOS/nixpkgs/pull/426309#issuecomment-3088959560

That'd be great!

In an ideal world we would remind users to add the links to the PR description _in addition_ to validating the commit messages in CI. However I suspect that removing the reminder and replacing it with CI validation would be enough to build a habit for most contributors.

---

Ignoring the possibility of CI for now:

To clarify, my position isn't that this reminder definitively needs to stay in the template.

Rather, my position is _if_ we want to encourage more authors to remember adding these links to their PRs (and commits), having a reminder in the template is a prominent and "in your face" way to do that.

A counter argument may be that there are countless other important things buried in guidance that could be "featured" in the PR template as a prominent reminder. Why do we use the template to promote this advice but leave other advice buried in CONTRIBUTING.md?

I'd argue the reason _this_ reminder is in the template, and not buried in other documentation, is that it relates directly to writing PR descriptions (and commit messages).
