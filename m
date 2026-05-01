From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: establish initial automation/AI/LLM policy
Date: Fri, 01 May 2026 14:15:24 +0000
Message-ID: <514587.rc3173507573@nixpkgs.nixlore.dev>
In-Reply-To: <514587.rc3168301332@nixpkgs.nixlore.dev>
References: <514587@nixpkgs.nixlore.dev> <514587.rc3168301332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514587#discussion_r3173507573
X-GitHub-Login: 7c6f434c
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

Right now we have a spectrum of impact between packages, and a spectrum of likely impact of changes (there are some changes to high-impact packages that are more like medium-impact themselves), and a corresponding spectrum of diligence and review expectations.

And yes, from time to time someone makes a wrong call and merges too a risky change too quickly and then there are reverts and general friction.

But also some details of the policy will impact specifically the long tail because in higher-impact areas things will need to pass more scrutiny regardless of the origin of the lines of code.
