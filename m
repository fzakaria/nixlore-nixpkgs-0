From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: establish initial automation/AI/LLM policy
Date: Thu, 30 Apr 2026 06:43:36 +0000
Message-ID: <514587.rc3166094435@nixpkgs.nixlore.dev>
In-Reply-To: <514587.rc3158099804@nixpkgs.nixlore.dev>
References: <514587@nixpkgs.nixlore.dev> <514587.rc3158099804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514587#discussion_r3166094435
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

When reflecting on this topic, I am wondering what the real value is for mentioning the specific tools and models used.

A user may also be using a collection of tools, such as:
- Cursor with Opus 4.7 for creating a plan
- OpenCode with Qwen 3.6-35b-a3b for implementing it
- Codex with GPT 5.5 for reviewing the changes
- GitHub Copilot for a second code review
- Claude code with Haiku for fixing typos

There are also web versions of Codex/Claude/...

This would end up with a very verbose list of advertising for the companies behind these tools, but I don't see the value above something like `Assisted-by: Coding agent`.
