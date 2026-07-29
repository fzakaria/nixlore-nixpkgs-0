From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nirimod: init at 0-unstable-2026-07-27
Date: Wed, 29 Jul 2026 19:03:45 +0000
Message-ID: <511328.c5122309925@nixpkgs.nixlore.dev>
In-Reply-To: <511328@nixpkgs.nixlore.dev>
References: <511328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511328#issuecomment-5122309925
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Note**: the commit in this PR doesn't follow the Nixpkgs [Automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy). Specifically (emphasis mine):

> ## Transparency
>
> All covered use of automated tooling for a contribution must be disclosed as part of that contribution.
>
> In the case of LLM‐based AI tooling used for commits, this **must be in the form of an `Assisted-by:` Git commit trailer**, including at least the tool name and the primary model name and version used for the contribution. **A `Co-authored-by:` trailer does not satisfy this policy.**
>
> Any adequate form of disclosure is permitted for other kinds of tooling and contribution. Pull request summaries and review comments must be disclosed separately to commits.

I only see a `Co-Authored-by` trailer left by Claude Code here…

I must note that the code itself looks fine, my only objection is to the improper LLM usage disclosure. Please amend the commit to satisfy the guidelines, and make sure your agent does not violate these in the future — specific tools to help with this may be available in your harness' documentation.
