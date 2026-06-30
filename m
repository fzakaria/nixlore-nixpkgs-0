From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: add AGENTS.md and symlink CLAUDE.md
Date: Tue, 30 Jun 2026 15:33:17 +0000
Message-ID: <534657.rc3499966372@nixpkgs.nixlore.dev>
In-Reply-To: <534657.rc3499380372@nixpkgs.nixlore.dev>
References: <534657@nixpkgs.nixlore.dev> <534657.rc3499380372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534657#discussion_r3499966372
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/AGENTS.md b/AGENTS.md
> @@ -0,0 +1,3 @@
> +Before modifying any files in this repository, please read and comply with the Automation/AI policy in [CONTRIBUTING.md](CONTRIBUTING.md#automationai-policy).
> +
> +Make no mistakes. We love you.

I think that is backwards, adding the assisted-by trailer is probably something the LLM can be asked to do automatically. That will improve the understanding of what/who might be responsible too.

I think the biggest issue with the effect it might have on public communications such as pre-filling GH pr templates. That is something that should be done by the end user, not a model. In fact it should probably be part of the prompt that any public communications (comments, prs, etc.) be explicitly written by the human not an agent (exempting of course clearly labeled bot accounts) and that PR templates should not be touched except by the human responsible.
