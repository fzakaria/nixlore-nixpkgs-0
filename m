From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.scspell: enable tests, fix license
Date: Thu, 12 Mar 2026 20:03:44 +0000
Message-ID: <478873.c4049660591@nixpkgs.nixlore.dev>
In-Reply-To: <478873@nixpkgs.nixlore.dev>
References: <478873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478873#issuecomment-4049660591
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Build failures should be unrelated to this change.
> ## `nixpkgs-review` result for [#478873](https://github.com/NixOS/nixpkgs/pull/478873)
> 
> Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)
> 
> Command: `nixpkgs-review pr 478873` Commit: [`c2c1bbb9f2eb868c1f6459e6b1659a299479ecd3`](https://github.com/NixOS/nixpkgs/commit/c2c1bbb9f2eb868c1f6459e6b1659a299479ecd3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c2c1bbb9f2eb868c1f6459e6b1659a299479ecd3..pull/478873/head)) Merge: [`7876ab1d49943f48d6bcaa33a13e420c0cb21507`](https://github.com/NixOS/nixpkgs/commit/7876ab1d49943f48d6bcaa33a13e420c0cb21507)
> 
> Logs: https://github.com/thunze/nixpkgs-review-gha/actions/runs/22326291717
> ### `x86_64-linux`
> ❌ 4 packages failed to build:
> 
> 
> ✅ 88 packages built:
> 
> 
> Error logs: `x86_64-linux`
> 
> ### `aarch64-linux`
> ❌ 4 packages failed to build:
> 
> 
> ✅ 88 packages built:
> 
> 
> Error logs: `aarch64-linux`
> 
> ### `aarch64-darwin` (sandbox = relaxed)
> ❌ 4 packages failed to build:
> 
> 
> ✅ 88 packages built:
> 
> 
> Error logs: `aarch64-darwin`

I have a problem with your update breaking `colcon-cargo`. The problem needs to be solved somehow.
