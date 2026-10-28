From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] isabelle: 2025-2 -> 2026
Date: Wed, 28 Oct 2026 15:16:42 +0000
Message-ID: <579996.c6472884611@nixpkgs.nixlore.dev>
In-Reply-To: <579996@nixpkgs.nixlore.dev>
References: <579996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579996#issuecomment-6472884611
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## :x: `nixpkgs-review` result
>
> Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`bfa707b`](https://github.com/Defelo/nixpkgs-review-gha/commit/bfa707b6886559a5de1a37f382be1963e1d22ad8))
>
> Command: `nixpkgs-review pr 579996 -a isabelle-components.isabelle-linter.tests`
> Commit: [`a47386a398a4dc3da3185419d7162cc3cac5b27b`](https://github.com/NixOS/nixpkgs/commit/a47386a398a4dc3da3185419d7162cc3cac5b27b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a47386a398a4dc3da3185419d7162cc3cac5b27b..pull/579996/head))
> Merge: [`325820bec6c1ce650a577487daedfccd5ea29940`](https://github.com/NixOS/nixpkgs/commit/325820bec6c1ce650a577487daedfccd5ea29940)
>
> Triggered by @jvanbruegge (1529052)
> Logs: https://github.com/jvanbruegge/nixpkgs-review-gha/actions/runs/40703482325/attempts/1
>
>
>
> ---
> ### `x86_64-linux`
> :white_check_mark: 1 test built:

>
- isabelle-components.isabelle-linter.tests.linter
> :white_check_mark: 4 packages built:

>
- isabelle
>
- isabelle-components.isabelle-linter
>
- verit
>
- tlaps
>
>
> ---
> ### `aarch64-linux`
> :x: 4 packages failed to build:

>
- isabelle
>
- isabelle-components.isabelle-linter
>
- isabelle-components.isabelle-linter.tests.linter
>
- tlaps
> :white_check_mark: 1 package built:

>
- verit
>
>
> ---
> ### `aarch64-darwin` (sandbox = relaxed)
> :x: 4 packages failed to build:

>
- isabelle
>
- isabelle-components.isabelle-linter
>
- isabelle-components.isabelle-linter.tests.linter
>
- tlaps
> :white_check_mark: 1 package built:

>
- verit
>

Looks like the polyml build failed, from what I can see of the logs. Can check tomorrow unless you can look at it somehow.
