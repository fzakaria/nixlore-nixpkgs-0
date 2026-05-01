From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: establish initial automation/AI/LLM policy
Date: Fri, 01 May 2026 20:57:53 +0000
Message-ID: <514587.rc3175196784@nixpkgs.nixlore.dev>
In-Reply-To: <514587.rc3158099804@nixpkgs.nixlore.dev>
References: <514587@nixpkgs.nixlore.dev> <514587.rc3158099804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514587#discussion_r3175196784
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -888,3 +888,74 @@ As mentioned previously, it is unfortunately perfectly normal for a PR to sit ar
> [...]
> +It is not permitted to submit automated contributions without any manual review or intervention, outside of standard community automation.
> +Automation without any manual review must not be used as the sole arbiter of whether to merge a change.
> +
> +## Transparency
> +
> +All covered use of automated tooling for a contribution must be disclosed as part of that contribution.
> +
> +In the case of LLM‐based AI tooling used for commits, this **must** be in the form of a Git commit trailer in the format `Assisted-by: AGENT_NAME:MODEL_VERSION`.

I think that it’s good to establish provenance here as part of transparent disclosure, and I don’t think it makes sense elide them because of considering them marketing any more than it does to treat disclosure of paid contributions the same way. I don’t see a world in which we’d regret recording this data, and I can think of multiple ways we might end up glad to have it on the record; we should certainly be prepared for certain tools or models to potentially pose more problems than others, I think, and [GHSA-67f2-674w-6g63](https://github.com/NixOS/nixpkgs/security/advisories/GHSA-67f2-674w-6g63) has given me a strong appreciation for maximalism in audit trails. (It also matches what other projects are doing.)

The exact format probably does not matter all that much, but we should likely clarify it further, yeah.
