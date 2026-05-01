From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: establish initial automation/AI/LLM policy
Date: Fri, 01 May 2026 13:17:23 +0000
Message-ID: <514587.rc3173292855@nixpkgs.nixlore.dev>
In-Reply-To: <514587.rc3168301332@nixpkgs.nixlore.dev>
References: <514587@nixpkgs.nixlore.dev> <514587.rc3168301332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514587#discussion_r3173292855
X-GitHub-Login: reckenrode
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

> Quality is not to put in front of quality throne, quality is to improve people's experience, and it costs effort, and for more peripheral packages availability at bad quality is often the best effort-benefit trade-off.

I’m using code quality as a proxy for determining how well this policy is working. Maybe it’s not the right way to measure it. Whatever that is, we should be able to make inferences based on how well it works in areas with a lot of scrutiny (i.e., “core” areas) to gain an intuition of how well it may working in areas with less.

Circling back to https://github.com/NixOS/nixpkgs/pull/514587#discussion_r3168857895, I think it’s a problem if there’s a distinction between “core” and “leaf” (or “critical” and “peripheral” or whatever). This is less of a technical concern and more about how the policy relates to contributing to Nixpkgs. If there are different rules depending on where or what people contribute, it will be a source of friction (and even worse if those rules are unwritten).
