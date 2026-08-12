From: "ErenAri" <ErenAri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aegisbpf: init at 0.10.0-unstable-2026-08-12
Date: Wed, 12 Aug 2026 18:59:14 +0000
Message-ID: <551808.c5271392438@nixpkgs.nixlore.dev>
In-Reply-To: <551808@nixpkgs.nixlore.dev>
References: <551808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551808#issuecomment-5271392438
X-GitHub-Login: ErenAri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the pointer @pyrox0 — addressed both:

- **Restored the PR template** (apologies for overwriting it on the first submission).
- **Automation/AI policy compliance:** disclosed the AI assistance in the PR summary and added an `Assisted-by: Claude Code (claude-opus-4-8)` trailer to the commits (not `Co-authored-by:`). I'm the responsible person accountable for this contribution and will answer review questions directly, rather than relaying to tooling. Confidence in correctness was established via automated verification per the policy: it builds hermetically in a `nixos/nix` sandbox (no network, no `/sys/kernel/btf`) → working `aegisbpf` binary, and `nixpkgs-vet` + eval/build CI pass.
