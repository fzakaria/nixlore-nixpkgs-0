From: "IanHollow" <IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: forward cc-wrapper hardening flags to Clang imports
Date: Thu, 24 Sep 2026 21:46:55 +0000
Message-ID: <566624.c5822783164@nixpkgs.nixlore.dev>
In-Reply-To: <566624@nixpkgs.nixlore.dev>
References: <566624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566624#issuecomment-5822783164
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Swift's C imports can miss expected compiler protections on Darwin. I ran `nixpkgs-review pr 566624 --tests --package swift` at commit `f1c90d88c6197c609c1f1108289fe14c85b8af62`. Swift built on aarch64 Darwin. Nixpkgs already marks its C++ interop test broken on that platform, so the review skipped that test.

I generated the build report with `nixpkgs-review` and prepared this summary with OpenAI Codex (GPT-6). I reviewed this comment before posting.
