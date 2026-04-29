From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: establish initial automation/AI/LLM policy
Date: Wed, 29 Apr 2026 19:10:09 +0000
Message-ID: <514587.rc3163531895@nixpkgs.nixlore.dev>
In-Reply-To: <514587.rc3158099804@nixpkgs.nixlore.dev>
References: <514587@nixpkgs.nixlore.dev> <514587.rc3158099804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514587#discussion_r3163531895
X-GitHub-Login: hoh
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

Some examples of `AGENT_NAME:MODEL_VERSION` could be useful, as there is still ambiguity.

For example, what would be the best form amongst the following?
-  `opencode/unsloth/Qwen3.6-27B-GGUF:UD-Q4_K_XL`
- @codex`/Qwen3.6-27B`
- `github.com/openai/codex/Qwen3.6-27B`
- `github.com/openai/codex/unsloth/Qwen3.6-27B-GGUF:UD-Q4_K_XL` (and we are lost in the `/`).
