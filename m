From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: establish initial automation/AI/LLM policy
Date: Thu, 30 Apr 2026 09:52:49 +0000
Message-ID: <514587.rc3167076386@nixpkgs.nixlore.dev>
In-Reply-To: <514587.rc3163968284@nixpkgs.nixlore.dev>
References: <514587@nixpkgs.nixlore.dev> <514587.rc3163968284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514587#discussion_r3167076386
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -888,3 +888,74 @@ As mentioned previously, it is unfortunately perfectly normal for a PR to sit ar
> [...]
> +Any adequate form of disclosure is permitted for other kinds of tooling and contribution.
> +Pull request summaries must be disclosed separately to commits.
> +
> +## Exemptions
> +
> +The following situations are fully or partially exempt:
> +
> +* Use of standard deterministic editor/IDE/formatter/text transformation tooling to produce changes that the author manually reviews and understands is exempt, including inline “auto‐completion” (even if LLM‐based) of short, rote snippets of text that do not contribute anything beyond boilerplate the author would have written anyway.

https://github.com/NixOS/nixpkgs/pull/514587#discussion_r3167058931 for 1 more spin at this intuition: what we want to require is the "slow mode", i.e. that the reviewer is not exposed to the "generator"'s artifacts at a pace any faster than their normal writing and review speed

> LLMs _are_ autocomplete

Yea I think we're referring to the "LLMs"-the wrappers around "LLMs"-the autocomplete blocks.
