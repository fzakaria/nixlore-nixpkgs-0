From: "bitbloxhub" <bitbloxhub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk4: 4.22.4 -> 4.22.5
Date: Mon, 21 Sep 2026 20:42:22 +0000
Message-ID: <561695.r5271648988@nixpkgs.nixlore.dev>
In-Reply-To: <561695@nixpkgs.nixlore.dev>
References: <561695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561695#pullrequestreview-5271648988
X-GitHub-Login: bitbloxhub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

From the [Automation/AI policy](https://github.com/NixOS/nixpkgs/blob/d5314a745f06f3c251aee7159800517b611ea1cc/CONTRIBUTING.md#automationai-policy):
> In the case of LLM‐based AI tooling used for commits, this **must** be in the form of an `Assisted-by:` Git commit trailer, including at least the tool name and the primary model name and version used for the contribution.
> A `Co-authored-by:` trailer does not satisfy this policy.

Your commit message does not follow this rule, since it uses a `Co-authored-by:` trailer (automatically added by Claude Code).

(Should we add linting for `noreply@anthropic.com` and similar `Co-authored-by` trailers into CI somehow?)
