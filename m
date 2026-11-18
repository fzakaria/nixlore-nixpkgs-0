From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: document reverts and merge disagreements
Date: Wed, 18 Nov 2026 10:23:43 +0000
Message-ID: <589077.rc4612347065@nixpkgs.nixlore.dev>
In-Reply-To: <589077.patch.333331de9dae@nixpkgs.nixlore.dev>
References: <589077@nixpkgs.nixlore.dev> <589077.patch.333331de9dae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589077#discussion_r4612347065
X-GitHub-Login: me-and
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

I'm not sure there's ever going to be a good answer here, but I want to ask the question anyway: what's the position if there is nobody responsible for the affected area?  Go straight to step 2, or something else?
