From: "Leixb" <Leixb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk: 1.5.0 -> 1.5.1
Date: Tue, 03 Nov 2026 08:39:25 +0000
Message-ID: <581213.c6599104616@nixpkgs.nixlore.dev>
In-Reply-To: <581213@nixpkgs.nixlore.dev>
References: <581213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581213#issuecomment-6599104616
X-GitHub-Login: Leixb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## ❌ `nixpkgs-review` result
> 
> Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))
> 
> Command: `nixpkgs-review pr 581213` Commit: [`4f848be5848551cfbd4a9c04d73a6295d21f4c95`](https://github.com/NixOS/nixpkgs/commit/4f848be5848551cfbd4a9c04d73a6295d21f4c95) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4f848be5848551cfbd4a9c04d73a6295d21f4c95..pull/581213/head)) Merge: [`0d0e27c7b47fcd1948a3c4836a9a6661c3a69d92`](https://github.com/NixOS/nixpkgs/commit/0d0e27c7b47fcd1948a3c4836a9a6661c3a69d92)
> 
> Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41585205624/attempts/1
> ### `x86_64-linux`
> ❌ 1 package failed to build:
> 
> 
> ### `aarch64-linux`
> ❌ 1 package failed to build:

Upstream tags pre-releases and overwrites them on the actual release. Not sure if `--use-github-releases` on `nix-update` would prevent this issue?

I'll close so the bot can pick up the correct tag
