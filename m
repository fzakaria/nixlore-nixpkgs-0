From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: document reverts and merge disagreements
Date: Wed, 18 Nov 2026 10:29:31 +0000
Message-ID: <589077.rc4612420500@nixpkgs.nixlore.dev>
In-Reply-To: <589077.patch.333331de9dae@nixpkgs.nixlore.dev>
References: <589077@nixpkgs.nixlore.dev> <589077.patch.333331de9dae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589077#discussion_r4612420500
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -584,6 +587,114 @@ If a contributor does not want committers to push to their branch, they must unc
> [...]
> +After the escalation, stop the merges in the disputed area.
> +
> +1. The affected area.
> +   The maintainers, the documentation team and the entries in [`ci/OWNERS`](./ci/OWNERS) know their area the best.
> +   Their judgement applies.
> +2. The committers as a group.
> +   Open a thread in the [`NixOS/nixpkgs-committers`](https://github.com/NixOS/nixpkgs-committers) repository and describe the disagreement.
> +   Keep the thread open for comments for at least one week.

```suggestion
   Open an issue in the [`NixOS/nixpkgs-committers`](https://github.com/NixOS/nixpkgs-committers) repository and describe the disagreement.
   Keep the issue open for at least one week.
```

I don't think it's necessarily obvious what "a thread" means; some GitHub repos have a "discussion" section as a separate space to "issues", but this repo doesn't have one. Similarly, most issues continue to be open for comments indefinitely, and I'd want to be clear that we want the issue itself to remain open, not just the ability for people to comment on it.

I don't think there's any cost to being explicit here.
