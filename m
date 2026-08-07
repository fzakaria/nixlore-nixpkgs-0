From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pijul: 1.0.0-beta.18 -> 1.0.0-beta.21
Date: Fri, 07 Aug 2026 06:35:06 +0000
Message-ID: <549978.r4880507600@nixpkgs.nixlore.dev>
In-Reply-To: <549978@nixpkgs.nixlore.dev>
References: <549978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549978#pullrequestreview-4880507600
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Reviewed the version and source update, the x86_64-linux build, and the seven affected packages reported by `nixpkgs-review`. The source hash matches the current non-yanked crates.io release, and CI is green. LGTM.

Non-blocking: Upstream does not appear to publish release notes for these beta versions. If you want to add a short summary to the PR body, something like this would cover the main user-visible changes:

> Notable changes since beta.18 include JSON output for `status`, improved Nest authentication and push signatures, replacement of `approve` with `http-token`, and replay logging enabled by default for debugging.

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)

Reviewed-by: geri1701 <geri1701@users.noreply.github.com>
