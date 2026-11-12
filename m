From: "thanegill" <thanegill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] changedetection-io: 0.53.6 -> 0.70.3; nixosTests.changedetection-io: init
Date: Thu, 12 Nov 2026 19:05:22 +0000
Message-ID: <498313.c6833196966@nixpkgs.nixlore.dev>
In-Reply-To: <498313@nixpkgs.nixlore.dev>
References: <498313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498313#issuecomment-6833196966
X-GitHub-Login: thanegill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## ❌ `nixpkgs-review` result
> Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))
> 
> Command: `nixpkgs-review pr 498313` Commit: [`fd837df8f984fbf1d0b126e6b5e35483d28301ec`](https://github.com/NixOS/nixpkgs/commit/fd837df8f984fbf1d0b126e6b5e35483d28301ec) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fd837df8f984fbf1d0b126e6b5e35483d28301ec..pull/498313/head)) Merge: [`5eaa95fd3a58992f224234455b7fdde5c1191bd3`](https://github.com/NixOS/nixpkgs/commit/5eaa95fd3a58992f224234455b7fdde5c1191bd3)
> 
> Logs: https://github.com/sheeeng/defelo-nixpkgs-review-gha/actions/runs/43200646100/attempts/1
> 
> ### `x86_64-linux`
> ✅ 1 package built:
> * changedetection-io
> 
> ### `aarch64-linux`
> ✅ 1 package built:
> * changedetection-io
> 
> ### `x86_64-darwin`
> ✅ _No rebuilds_
> 
> ### `aarch64-darwin` (sandbox = relaxed)
> ❌ 1 package failed to build:

 Added `__darwinAllowLocalNetworking = true;`
