From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] assorted UI applications: add man output
Date: Mon, 12 Jan 2026 15:33:18 +0000
Message-ID: <459890.c3739160468@nixpkgs.nixlore.dev>
In-Reply-To: <459890@nixpkgs.nixlore.dev>
References: <459890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459890#issuecomment-3739160468
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > How come I wasn't pinged by CI for the GnuRadio changes here? Could it be because one of the `prepare` steps in CI failed?
> 
> Hence I restarted it. I cannot tell you why it still didn't request reviews. The CI was probably buggy at this point in time.

OK I appreciate the effort, but still you should have noticed that the PR hasn't got any reviewers although the packages do have `meta.maintainers`.

> "right away", the issue was open for 2 (!) hours and I was only on my phone noting another problem I see saw in the reproducer.

Everyone can make mistakes (we are humans..), but what was mostly missing is your acknowledgment of your mistake. The fact you did comment on the issue but tailored the discussion elsewhere makes one think you don't acknowledge your mistake at all, and that's a very bad impression.

> What is more worrying to me is that you are just assuming that I am acting in bad faith and straight up throwing accusations around without first letting me take a look at what went wrong here.

I'm sorry I gave you this impression. Overall I feel your intentions are very good. What bothered me here most was the lack of responsibility, both before the act and afterwards.

BTW for every PR I target `staging`, I create a branch locally with the same name but with a `@master` suffix, and I test whether the changes when applied on branch `master`, don't affect badly the relevant attributes on branch `master`.

Multiple outputs are a tricky business, and should be tested thoroughly.
