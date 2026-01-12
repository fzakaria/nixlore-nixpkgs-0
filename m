From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] assorted UI applications: add man output
Date: Mon, 12 Jan 2026 21:22:45 +0000
Message-ID: <459890.c3740542219@nixpkgs.nixlore.dev>
In-Reply-To: <459890@nixpkgs.nixlore.dev>
References: <459890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459890#issuecomment-3740542219
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OK I appreciate the effort, but still you should have noticed that the PR hasn't got any reviewers although the packages do have meta.maintainers.

Yeah, I don't know why that didn't spark anything in my head 😅 For multiple packages that should indeed not happen. 

> Everyone can make mistakes (we are humans..), but what was mostly missing is your acknowledgment of your mistake. The fact you did comment on the issue but tailored the discussion elsewhere makes one think you don't acknowledge your mistake at all, and that's a very bad impression.

I was probably saying it out loud to me but didn't wrote it down. 😅 Sorry about that. I just wanted to take a look myself if the package builds or not before saying anything about that. Should have probably mentioned that in the comment in hindsight.

> BTW for every PR I target staging, I create a branch locally with the same name but with a @master suffix, and I test whether the changes when applied on branch master, don't affect badly the relevant attributes on branch master.

I usually use merge-base to find a common base and easily build things. Works most of the time unless something needs to be rebased onto staging because of a merge conflict. 

---

You just beat me to fixing it. The PR was already merged when I opened the tab on my PC to take a look at the breakage I caused a couple of months ago. 😅

And I was very thrown off by your first comment. Usually taking a look at your PRs is kinda fun as they are well made and thoroughly tested and I usually can only ask a question or two. I wanted to keep that up as merging such PRs is always fun and refreshing to my mood.
