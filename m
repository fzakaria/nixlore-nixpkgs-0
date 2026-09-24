From: "IanHollow" <IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: keep Darwin builds sandboxed
Date: Thu, 24 Sep 2026 21:47:00 +0000
Message-ID: <566625.c5822784245@nixpkgs.nixlore.dev>
In-Reply-To: <566625@nixpkgs.nixlore.dev>
References: <566625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566625#issuecomment-5822784245
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Claude Code could not build from source in a Darwin sandbox while its package asked to run outside that sandbox. I ran `nixpkgs-review pr 566625 --tests --package claude-code` at commit `5ddd0e460205c87d891c4c87831eab7e393af0b5`. The package built on aarch64 Darwin. The PR body records the later build at the current head with sandboxing enabled and the installed version check.

I generated the build report with `nixpkgs-review` and prepared this summary with OpenAI Codex (GPT-6). I reviewed this comment before posting.
