From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] assorted UI applications: add man output
Date: Mon, 12 Jan 2026 12:36:56 +0000
Message-ID: <459890.c3738353378@nixpkgs.nixlore.dev>
In-Reply-To: <459890@nixpkgs.nixlore.dev>
References: <459890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459890#issuecomment-3738353378
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How come I wasn't pinged by CI for the GnuRadio changes here? Could it be because one of the `prepare` steps in CI failed?

Hence I restarted it. I cannot tell you why it still didn't request reviews. The CI was probably buggy at this point in time.

> the fact that you haven't created a PR right away reverting the changes to Gnuradio, is very worrying.

"right away", the issue was open for 2 (!) hours and I was only on my phone noting another problem I see saw in the reproducer. I actually wanted to just take a look at the build failure when you already fixed it. I am not 24/7 on a laptop and ready to look at issues that pop up in NixOS. I do not see anything worrying here. When you are doing changes, you are sometimes doing mistakes and I build all packages I changed here and verified that the changes where correct. I don't know why that slipped by or what changed in the meantime.

> Also, even if the PR changes are justified, they should have been split to separate PRs per package.

I tried splitting things up but when you are splitting man pages for the biggest 30 packages then doing 30 PRs for them is just not feasible. 

> The minimum was to at least split the changes that need to go through `staging` and those that don't.

I tried to group all the packages here that caused many rebuilds.

> BTW, what does assorted UI applications mean? Such an obscure PR title, mixing changes to seemingly unrelated packages, should definitely get a review - this is not a trivial package version bump PR.

I am doing an experiment which is private at this point and from that a list of packages fell out that have no man page outputs and I picked the biggest packages from them. The packages have all in common that they are big and have no man page output.

---

What is more worrying to me is that you are just assuming that I am acting in bad faith and straight up throwing accusations around without first letting me take a look at what went wrong here.
