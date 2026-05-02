From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: establish initial automation/AI/LLM policy
Date: Sat, 02 May 2026 07:44:46 +0000
Message-ID: <514587.rc3176347647@nixpkgs.nixlore.dev>
In-Reply-To: <514587.rc3164150206@nixpkgs.nixlore.dev>
References: <514587@nixpkgs.nixlore.dev> <514587.rc3164150206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514587#discussion_r3176347647
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -888,3 +888,74 @@ As mentioned previously, it is unfortunately perfectly normal for a PR to sit ar
>  
>  Please don't blow up situations where progress is happening but is merely not going fast enough for your tastes.
>  Honking in a traffic jam will not make you go any faster.
> +
> +# Automation/AI policy

> We have an essentially pragmatic policy that splits the difference as a result: community values encode our [preference for FOSS, but support for users’ need for non‐Free software](https://nixos.org/governance/#community-values-choice) explicitly; we allow arbitrary non‐Free packages, but we ensure that they are appropriately labelled, and only build packages with FOSS licences on Hydra.

This is a false equivalence. We _package_ non-free software, but nixpkgs itself is free. Likewise, we _package_ some LLM-generated software, and here we are deciding whether to allow LLM output in nixpkgs. I think the equivalence should be between non-free code _in_ nixpkgs and LLM-generated code _in_ nixpkgs.

> But I think it would be fair to say that there’s no single “Nixpkgs stance on non‐Free software”

Sorry if this comes off as pedantic, but regarding non-free code _in nixpkgs_, the single stance exists [in the license](https://github.com/NixOS/nixpkgs/blob/master/COPYING).

If we are to copy our free-software policy, and agree that LLMs and their output are at least as problematic as non-free software, I think we should ban LLM output altogether, while keeping packages for LLM-generated projects to support the users' needs[^1].

[^1]: And ideally label them as LLM-generated, though I understand doing this accurately may be unfeasible at the moment.
