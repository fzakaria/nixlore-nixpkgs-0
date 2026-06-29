From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] AGENTS.md: init
Date: Mon, 29 Jun 2026 14:33:08 +0000
Message-ID: <536668.r4592733147@nixpkgs.nixlore.dev>
In-Reply-To: <536668@nixpkgs.nixlore.dev>
References: <536668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536668#pullrequestreview-4592733147
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is still too generated and verbose.

There's no point telling an agent

> Assist a human contributor.

or

> Follow the checklist

or

> - Did you understand the issue being asked?

(all of these sound like genericisms to me that do not help a machine doing its job) or

> The user is responsible for the changes you do. You are just a tool to do it faster.

For this last one in particular I do not see what concretely it will achieve.

I also don't think there's a point in

```
**Ask first**

- Commit changes.
- Push changes.
- Open/update PRs.
- Comments.
- Destrutive Git operations: force-push, rebase, history rewrite.
- Set up a worktree for a branch.
```

because that surely depends on the individual user's preference on how to use their tools.

---

In alignment with what I wrote [here](https://discourse.nixos.org/t/lets-create-skills-for-nixpkgs-development/78627/19) I suggest to write this file fully by hand, and keep it as minimal as possible.

Be able to justify every line. For example:

* Ask your agent to package some software. Does it declare success on something suboptimal, such as fail to run the formatter? Then add 1 line to `AGENTS.md`, do the same again, and see if it helps. Finally, remove the line again, and observe it fail again. Then report here that this helped and why.

The guiding pricing principle should be:

* For contributors that choose to use a LLM to work on nixpkgs, what are concrete points that will uncontroversially help their work?
