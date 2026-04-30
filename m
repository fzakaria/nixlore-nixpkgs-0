From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: establish initial automation/AI/LLM policy
Date: Thu, 30 Apr 2026 14:10:49 +0000
Message-ID: <514587.rc3168532560@nixpkgs.nixlore.dev>
In-Reply-To: <514587.rc3168301332@nixpkgs.nixlore.dev>
References: <514587@nixpkgs.nixlore.dev> <514587.rc3168301332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514587#discussion_r3168532560
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -888,3 +888,74 @@ As mentioned previously, it is unfortunately perfectly normal for a PR to sit ar
> [...]
> +Contributors are expected to be able to answer questions about their contribution and respond to feedback appropriately.
> +A contributor submitting a contribution intended for inclusion in Nixpkgs is also responsible for ensuring that it is [appropriately licensed](https://github.com/NixOS/nixpkgs/blob/master/COPYING) and credited, and not encumbered by any incompatible copyright.
> +
> +When output from automated tooling is used in contributions, a contributor must establish confidence in that output.
> +This can be achieved by establishing confidence in the correctness of the tooling’s logic, manual review of the included output, or using further automation to verify the output (e.g. programmatically checking whether a refactor avoids causing rebuilds).
> +As the inner workings of LLM‐based AI tools cannot be sufficiently understood at present, only the latter two options are available when those are used.
> +When automation is used to verify output, the verification tooling itself must be disclosed and reviewed in line with this policy.
> +

No matter how close your package to leaves, it's not the only criterium. Popularity, despite being loose and, in case of Nixpkgs, unmeasurable, also adds to the importance.

Now to your points:
- your pros:
  1. not applicable, package requests stopped being accepted about a year ago
  2. depends on how many people use it and care about it and its Nix recipe
  3. you will eventually gain more experience in how Nix(pkgs) works, either by contributing to Nixpkgs or by maintaining your system/home config (or both)
- your cons:
  1. the policy in question already covers the acceptability
  2. (and 3.) it's always better to learn stuff yourself than pretend to know more than you actually know. say, you package doesn't include something one considers important (like systemd units or shell completions), they reach out to you, but you're clueless about that exact aspect because you vibe-coded it. would it be a good situation for you and them?
