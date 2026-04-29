From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: establish initial automation/AI/LLM policy
Date: Wed, 29 Apr 2026 03:01:52 +0000
Message-ID: <514587.rc3158359287@nixpkgs.nixlore.dev>
In-Reply-To: <514587.rc3158099804@nixpkgs.nixlore.dev>
References: <514587@nixpkgs.nixlore.dev> <514587.rc3158099804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514587#discussion_r3158359287
X-GitHub-Login: vikanezrimaya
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

Also I think it would be nice to clarify behavior if several harnesses/models were used. One `Assisted-by` trailer for each model/harness pair?
