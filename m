From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: document reverts and merge disagreements
Date: Mon, 16 Nov 2026 17:06:22 +0000
Message-ID: <589077.rc4588893541@nixpkgs.nixlore.dev>
In-Reply-To: <589077.patch.333331de9dae@nixpkgs.nixlore.dev>
References: <589077@nixpkgs.nixlore.dev> <589077.patch.333331de9dae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589077#discussion_r4588893541
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -584,6 +587,114 @@ If a contributor does not want committers to push to their branch, they must unc
> [...]
> +> [`maintainers/README.md`](./maintainers/README.md#definition-and-role-of-the-maintainer) describes the priority of a maintainer on their own packages.
> +> This priority applies within the area of the maintainer, and a stated reason and a notice to the author remain necessary.
> +
> +### When committers disagree
> +[merge-disagreement]: #when-committers-disagree
> +
> +Two committers can disagree about whether a change belongs in Nixpkgs.
> +Do not merge harder, and do not revert harder.

Nitpick: what counts as merging 'harder'? Do we maybe want something akin to Wikipedia's 3RR?

Also: IMO, the state while the change is being argued on should always be reverted (i.e. status quo). This slows down nixpkgs's ability to respond to external factors (such as increasing LLM adoption) but in the absence of sufficient data my gut tells me that nixpkgs having to respond to external factors is less frequent than internal factors and prevents gaming the system by being the first one to make the change and then having all merges blocked while the change gets disputed.
