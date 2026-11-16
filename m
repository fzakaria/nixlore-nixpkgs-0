From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: document reverts and merge disagreements
Date: Mon, 16 Nov 2026 16:25:45 +0000
Message-ID: <589077.rc4588407975@nixpkgs.nixlore.dev>
In-Reply-To: <589077.patch.333331de9dae@nixpkgs.nixlore.dev>
References: <589077@nixpkgs.nixlore.dev> <589077.patch.333331de9dae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589077#discussion_r4588407975
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -584,6 +587,114 @@ If a contributor does not want committers to push to their branch, they must unc
> [...]
> +  Explain the problem, and refer to this section.
> +  Give the author and the reviewers of the original change at least 24 hours to answer.
> +  Wait a little longer when the original change is old and it has many reviews.
> +  Do not revert a change to the documentation or to the policy on the same day.
> +
> +> [!TIP]
> +> The area that the change affects makes the decision.
> +> The rank of the person who reverts does not give authority over this decision.

Nitpick: this is a bit unclear as written (actually, I'm still not entirely clear I understand the second sentence). This is my interpretation, let me know if this is wrong:


```suggestion
> Under normal circumstances, only those in change of the area that the change affects may authorize a revert, and if a revert is authorized, it must be merged.
```

It might be worth adding this as a rule to the merge bot if this interpretation is correct?
