From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: establish initial automation/AI/LLM policy
Date: Wed, 29 Apr 2026 20:47:08 +0000
Message-ID: <514587.rc3164067539@nixpkgs.nixlore.dev>
In-Reply-To: <514587.rc3161680570@nixpkgs.nixlore.dev>
References: <514587@nixpkgs.nixlore.dev> <514587.rc3161680570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514587#discussion_r3164067539
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -888,3 +888,74 @@ As mentioned previously, it is unfortunately perfectly normal for a PR to sit ar
> [...]
> +## Accountability
> +
> +Everyone who submits a contribution to Nixpkgs is responsible for it, regardless of the use of automated tooling.
> +Before submission, they are expected to establish a reasonable level of understanding of the contribution and belief in its correctness.
> +Contributors are expected to be able to answer questions about their contribution and respond to feedback appropriately.
> +A contributor submitting a contribution intended for inclusion in Nixpkgs is also responsible for ensuring that it is [appropriately licensed](https://github.com/NixOS/nixpkgs/blob/master/COPYING) and credited, and not encumbered by any incompatible copyright.
> +
> +When output from automated tooling is used in contributions, a contributor must establish confidence in that output.

"leave the codebase better than you found it" is a good guideline, but would be indeed subjective to be a hard rule.

May be worth a mention *somewhere* in the contribution guidelines though. Explicitly, because even though it's common-sense for many long-time maintainers, I feel like newcomers may benefit from a reminder. And I feel the positive sentiment as in "try to strive for this ideal" would offset the "don't do this, don't do that" of hard-and-fast rules aimed at low-effort contributions mentally, encouraging good contributions instead of just discouraging bad ones.
