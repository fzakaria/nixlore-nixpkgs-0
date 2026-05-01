From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: establish initial automation/AI/LLM policy
Date: Fri, 01 May 2026 21:00:20 +0000
Message-ID: <514587.rc3175204223@nixpkgs.nixlore.dev>
In-Reply-To: <514587.rc3163731636@nixpkgs.nixlore.dev>
References: <514587@nixpkgs.nixlore.dev> <514587.rc3163731636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514587#discussion_r3175204223
X-GitHub-Login: emilazy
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

While I don’t love the slashes, I think “and” here is misleading, as the policy considers automation in general quite uniformly and treats the latter a subset of the former. I think adding the quotes would be more likely to confuse people than help; in the actual body text, “LLM‐based AI tools” is used consistently, which I think should be sufficiently precise, but the title should aim for obviousness and discoverability, which means sticking to common terminology. (Otherwise, it could just be the “automation policy”.)

A non‐standard term like “data-driven programs” seems like it would invite more bikeshedding over the boundaries. I’m tempted to say this and https://github.com/NixOS/nixpkgs/pull/514587#discussion_r3163362758 cancel each other out 😅
