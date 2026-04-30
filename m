From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: establish initial automation/AI/LLM policy
Date: Thu, 30 Apr 2026 19:27:52 +0000
Message-ID: <514587.rc3170358252@nixpkgs.nixlore.dev>
In-Reply-To: <514587.patch.e0962eb971d9@nixpkgs.nixlore.dev>
References: <514587@nixpkgs.nixlore.dev> <514587.patch.e0962eb971d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514587#discussion_r3170358252
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -888,3 +888,74 @@ As mentioned previously, it is unfortunately perfectly normal for a PR to sit ar
> [...]
> +
> +Deliberate violations of this policy are considered to break the [Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) clause against “Wasting other people’s time with low quality contributions, including but not limited to LLM and bot spam”.
> +If a contribution clearly violates the policy – e.g. the contributor admits it is in violation without working to fix it, or there are AI tool attributions that do not meet our required format – it is acceptable for anyone with technical permissions to close or hide it, pointing to this policy if necessary.
> +Repeated violations are grounds for further moderation action.
> +
> +## Credits
> +
> +This policy takes inspiration from similar policies in [LLVM](https://llvm.org/docs/AIToolPolicy.html), [Mesa](https://gitlab.freedesktop.org/mesa/mesa/-/blob/mesa-26.1.0-rc1/docs/submittingpatches.rst?ref_type=tags), [Fedora](https://docs.fedoraproject.org/en-US/council/policy/ai-contribution-policy/), and the [Linux kernel](https://docs.kernel.org/7.0/process/coding-assistants.html), along with [a proposal by the author of Anubis](https://xeiaso.net/notes/2025/assisted-by-footer/).

Here's a good example of "playing safe" (thank you `@xhalo32` for the link):

> Note that using an LLM when writing comments on github or Zulip is not allowed: use your own words.
> https://leanprover-community.github.io/contribute/#use-of-ai

I believe Mathlib's decision is particularly relevant to us, because it's a very similar project: it's a holistic and orderly compilation of our collective human knowledge about everything-mathematics in a single unified language, same as Nixpkgs is a compilation of collective human knowledge about everything-software. Projects like Mathlib and Nixpkgs (...Wikipedia) are precisely where we need to establish a "blood-brain barrier" and prevent parasitic feedback loops: "Nixpkgs is an [input, not an output](https://discourse.nixos.org/t/policy-on-vibe-coded-nix-tools/76300/26)"
