From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cdxgen: 13.0.1 -> 13.7.0
Date: Wed, 30 Sep 2026 06:45:58 +0000
Message-ID: <568503.c5905715794@nixpkgs.nixlore.dev>
In-Reply-To: <568503@nixpkgs.nixlore.dev>
References: <568503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568503#issuecomment-5905715794
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ### `aarch64-darwin` (sandbox = relaxed)
> ❌ 3 packages failed to build:

Is this an issue with pnpm 12, perhaps ([logs](https://github.com/eljamm/nixpkgs-review-gha/actions/runs/36679052474/job/109770329591#step:6:1807))?

```shellSession
cdxgen-pnpm-deps> Running phase: fixupPhase
cdxgen-pnpm-deps> jq: parse error: Invalid numeric literal at line 3, column 5
error: Cannot build '/nix/store/l6y119pqbj3gr0c894i7qi19jnrgff5w-cdxgen-pnpm-deps.drv'.
```
