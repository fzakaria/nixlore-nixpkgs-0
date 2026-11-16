From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: document reverts and merge disagreements
Date: Mon, 16 Nov 2026 17:44:03 +0000
Message-ID: <589077.rc4589311349@nixpkgs.nixlore.dev>
In-Reply-To: <589077.patch.333331de9dae@nixpkgs.nixlore.dev>
References: <589077@nixpkgs.nixlore.dev> <589077.patch.333331de9dae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589077#discussion_r4589311349
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -584,6 +587,114 @@ If a contributor does not want committers to push to their branch, they must unc
> [...]
> +Do not merge or revert the work of the other person to win the argument.
> +
> +Escalate in this order.
> +After the escalation, stop the merges in the disputed area.
> +
> +1. The affected area.
> +   The maintainers, the documentation team and the entries in [`ci/OWNERS`](./ci/OWNERS) know their area the best.
> +   Their judgement applies.

Just to make sure I correctly understand this: maintainers of a subsystem can revert if they consider a change problematic or unfit? Only if this causes more escalation move to step two?

I'm not entirely sure how to read this given "stop the merges" above, but making changes (with a reasonable time for feedback as indicated in the above section, of course) is  what seems to be the natural thing for a maintainer to do, no?
