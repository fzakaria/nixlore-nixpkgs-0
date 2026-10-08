From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vortex: init at 2.4.0
Date: Thu, 08 Oct 2026 08:59:23 +0000
Message-ID: <491344.c6056413154@nixpkgs.nixlore.dev>
In-Reply-To: <491344@nixpkgs.nixlore.dev>
References: <491344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491344#issuecomment-6056413154
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added the requested `meta.problems.broken` notice in signed head `9b8eb7a6e6d4a0739f823e604a69ecdd8a64ac3f`, preserving the x86_64-linux scope. Original assistance and Matt Sturgeon's co-author credit remain in the preserved history.

[Run 37779667101](https://github.com/caniko/nixpkgs-review-gha/actions/runs/37779667101) selected neither `vortex` nor `vortex.tests.packaging`: its report has an empty result and systems list. The successful job is not a package or packaging-test pass. Current qualification still needs explicit selection of both attributes, with the scoped `problems.handlers.vortex.broken = "warn"` policy, through the supported review controller. Historical package results qualify only their recorded source.

MattSturgeon's [Linux-readiness/platform hold](https://github.com/NixOS/nixpkgs/pull/491344#issuecomment-6001514698) and CHANGES_REQUESTED review remain outstanding. Please retain those concerns for accountable human review.

Live target observed for this reconciliation: `bdd980032bf95c99a5974c9fd2e11f429bd4f9a3`. The current required `no PR failures` status passes. A complete Git comparison from the recorded qualification targets touches no candidate package paths; this source-path audit does not establish current dependency-closure equivalence or final merge acceptance.

@codex review

Please review the complete proposal at `9b8eb7a6e6d4a0739f823e604a69ecdd8a64ac3f` against current `master` (observed `bdd980032bf95c99a5974c9fd2e11f429bd4f9a3`), including all package, helper and test files. This reconciles the existing unanswered request in place. Native full-code completion is still outstanding.

AI-assisted maintenance and text: OpenCode (GPT-6.1 Sol); source diagnostics: Codex CLI (gpt-5.6-sol).
