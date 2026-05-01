From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: establish initial automation/AI/LLM policy
Date: Fri, 01 May 2026 14:28:02 +0000
Message-ID: <514587.rc3173552049@nixpkgs.nixlore.dev>
In-Reply-To: <514587.patch.e0962eb971d9@nixpkgs.nixlore.dev>
References: <514587@nixpkgs.nixlore.dev> <514587.patch.e0962eb971d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514587#discussion_r3173552049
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

Would it be a good idea to insert something like «Optionality» section? In the direction that any automation that accepts unpredictability not coming from the very task statement (like if we package something compiled we have to live with the compiler's optimiser's quirks…) should not, under current version of the policy, be an expected part of the workflow?

Given that the policy will quite probably need to be updated either based on ethical negotiations or on legal clarifications, it would be prudent to make sure it is always about what contributions get accepted, not about suddenly losing load-bearing workflows touching all contributions.

(And also, S3 and GitHub is enough of dependencies on evil oligopolies for now, maybe we could skip adding another one)
