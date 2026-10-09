From: "vomba" <vomba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kubernetes-helmPlugins: add helm-secrets-getter and post-renderer
Date: Fri, 09 Oct 2026 11:19:42 +0000
Message-ID: <550436.c6079832895@nixpkgs.nixlore.dev>
In-Reply-To: <550436@nixpkgs.nixlore.dev>
References: <550436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550436#issuecomment-6079832895
X-GitHub-Login: vomba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yurrriq Would you review this Helm 4 plugin packaging when you have time? The refresh updates the CLI, getter, and post-renderer together to 4.7.9. The getter/post-renderer capabilities are still missing from master; #531207 only updates the existing CLI package.

The PR description contains refreshed build and smoke evidence, including encrypted `secrets://` values and `--evaluate-templates`. This remains a draft pending human review of the refreshed contribution under the automation/AI policy. No Darwin rebuild is claimed. A formal review request is not permitted for this account, so this mention is the review invitation.

Disclosure: this comment and the refresh were assisted by omp using OpenAI GPT-6.1-sol (`openai-codex/gpt-6.1-sol`).
