From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "maintainers: init kaynetik"
Date: Fri, 15 May 2026 08:10:06 +0000
Message-ID: <508528.c4458132845@nixpkgs.nixlore.dev>
In-Reply-To: <508528@nixpkgs.nixlore.dev>
References: <508528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508528#issuecomment-4458132845
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Nixpkgs core team looked into this due to the large amount of discussion it generated.

In our view, the main issue is not the lack of active approval from existing maintainers but rather the fact that the original PR was merged in two days without them having been notified at all – we think that outside of large treewide changes, maintainers should at least be pinged on PRs that touch their packages, even when they’re merged quickly. Volunteering to be a maintainer is certainly generally welcome, but as it’s non‐urgent and reasonably high‐impact due to the merge bot and the deference we give to maintainers, we would consider it to be in the class of changes we’d expect to give existing maintainers time to review, especially for core or security‐critical packages.

We have a [written guideline](https://github.com/NixOS/nixpkgs/tree/master/maintainers#definition-and-role-of-the-maintainer) stating a general expectation for committers to wait a week before merging a change without maintainer response, although we accept that this doesn’t fully track the reality of Nixpkgs, where we generally swiftly merge uncontroversial fixes and clean‐ups, often can’t reasonably wait for a week during staging cycles, and have many absentee maintainers. We think that landing https://github.com/NixOS/nixpkgs/pull/508793 in some form to clarify expectations around maintainer additions specifically is a good way forward, along with amending written guidelines around maintainer review to ensure they’re in line with reality; we plan to work on this.

@drupol While maintainership isn’t ownership and we don’t require active agreement from maintainers to merge PRs, and we're aware that it can be confusing that maintainers are usually but not always requested automatically by CI, we strongly encourage ensuring that maintainers are always pinged before proceeding without them to avoid similar problems going forward.
