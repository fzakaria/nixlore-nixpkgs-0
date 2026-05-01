From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: establish initial automation/AI/LLM policy
Date: Fri, 01 May 2026 21:39:51 +0000
Message-ID: <514587.rc3175324331@nixpkgs.nixlore.dev>
In-Reply-To: <514587.rc3173552049@nixpkgs.nixlore.dev>
References: <514587@nixpkgs.nixlore.dev> <514587.rc3173552049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514587#discussion_r3175324331
X-GitHub-Login: 7c6f434c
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

Something in the direction of:

> Contributions that add automation to widely-used workflows, e.g. by adding CI checks, should only add automation that can be reasonably expected to be more or less deterministic and predictable, and to be developed towards improvent in determinism and predictability.
