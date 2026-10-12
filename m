From: "IanHollow" <IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mole-cleaner: 1.46.0 -> 1.58.0
Date: Mon, 12 Oct 2026 16:39:37 +0000
Message-ID: <571553.r5493637776@nixpkgs.nixlore.dev>
In-Reply-To: <571553@nixpkgs.nixlore.dev>
References: <571553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571553#pullrequestreview-5493637776
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks, these changes address the failures I raised. Tested head `84b9b0fef873461c9bcff7f91c7287fdb1da1c32` on native aarch64-darwin with `sandbox = true`, `sandbox-fallback = false`, and no remote builders. The package built successfully through the enabled Go tests, completion installation, and version check. Version/help, analysis JSON, completions, and update/remove guards also passed smoke checks.

Using stdenv's PATH for tail and moving completion generation to postFixup are reasonable fixes. The interactive update suppression is restored too.

Review prepared with Codex using GPT-6, separate standards/correctness review agents, and native Nix build/runtime verification. Reviewed by the submitting maintainer before posting.

Reviewed-by: IanHollow <IanHollow@users.noreply.github.com>
