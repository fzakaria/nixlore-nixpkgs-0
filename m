From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: establish initial automation/AI/LLM policy
Date: Wed, 29 Apr 2026 14:16:37 +0000
Message-ID: <514587.rc3161685379@nixpkgs.nixlore.dev>
In-Reply-To: <514587.patch.e0962eb971d9@nixpkgs.nixlore.dev>
References: <514587@nixpkgs.nixlore.dev> <514587.patch.e0962eb971d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514587#discussion_r3161685379
X-GitHub-Login: jackrosenberg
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

Hey all,

I fear that this policy is still too permissive. I see the effort put into guardrails to guide LLM users to use their tools responsibly, but am scared that this will still encourage a flood of low effort contributions.

As you say, we are fundamentally bottlenecked on manual review. I am not enthusiastic about reviewing code that could be AI generated. I do not want to spend my time explaining why something fails, and how it can be fixed, to someone who will just pass it along to their chatbot. I do not think that allowing LLM generated content, even clearly labled, will help the burden of manual reviewers.

I believe automated, deterministic, auditable tools fundamentally differ from LLMs. While I agree that holding them to at least the same standards is a good starting point, I believe they should be held to a much stricter one - if allowed at all.

That said, I appreciate that a stance is being taken. Thank you for your transparency and request for feedback.
