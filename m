From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: remove optional builtins prefixes from prelude functions
Date: Fri, 16 Jan 2026 22:55:08 +0000
Message-ID: <447403.c3762142863@nixpkgs.nixlore.dev>
In-Reply-To: <447403@nixpkgs.nixlore.dev>
References: <447403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447403#issuecomment-3762142863
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> > If the backport is made of 5 commits (freshly generated, but still tagged with `(cherry picked from commit ...)`), then CI will be able to higlight the difference with the original commits from master, aiding review.
>
> Are you referring to some general GitHub feature, or just https://github.com/NixOS/nixpkgs/pull/480781#pullrequestreview-3672235520?

I was refering to that review that our CI posts, yes. GitHub doesn't have any native features for inspection backports and comparing them to the original.

> I usually run something like the following locally:
>
> ```fish
> diff <(git show "$COMMIT_1") <(git show "$COMMIT_2")
> ```
That's essentially what our CI does. It relies on the backport having a `(cherry picked from commit ...)` tag to know which commit to compare with.
