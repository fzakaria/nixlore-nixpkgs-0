From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: establish initial automation/AI/LLM policy
Date: Thu, 30 Apr 2026 15:18:01 +0000
Message-ID: <514587.rc3168973239@nixpkgs.nixlore.dev>
In-Reply-To: <514587.rc3164402897@nixpkgs.nixlore.dev>
References: <514587@nixpkgs.nixlore.dev> <514587.rc3164402897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514587#discussion_r3168973239
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -888,3 +888,74 @@ As mentioned previously, it is unfortunately perfectly normal for a PR to sit ar
> [...]
> +Every contribution to Nixpkgs and related development venues, including code, documentation, and communication on GitHub and Matrix, must have a **responsible person in the loop** who is accountable for that contribution and reviews it before submission, and must **transparently disclose** any non‐trivial use of automation to produce it, including but not limited to LLM‐based AI tools.
> +
> +The following sections give more detail.
> +
> +## Scope
> +
> +Any use of automated tools to generate non‐trivial amounts of output as part of a contribution, in whole or in part, verbatim or edited, is covered by this policy, except as listed in the Exemptions section.
> +Both LLM‐based AI tools and hand‐written automation are covered.

opened https://github.com/nix-community/nix-init/pull/784 to add the assisted-by trailer to `nix-init --commit`

> the point is that `nix-init` will always lack in adherence to nixpkgs standards, and I could name a couple of other basic issues that have not been addressed for literal years.

nix-init was barely maintained for a while, I've since picked up the maintenance again and fixed most of the outdatedness. one of my goals for nix-init is to closely follow nixpkgs conventions, please open an issue upstream for any issue you are still running into, so I can take a look at them @eclairevoyant
