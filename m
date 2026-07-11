From: "kenis1108" <kenis1108@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: add x86_64-darwin support
Date: Sat, 11 Jul 2026 22:36:00 +0000
Message-ID: <540738.c4949006797@nixpkgs.nixlore.dev>
In-Reply-To: <540738@nixpkgs.nixlore.dev>
References: <540738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540738#issuecomment-4949006797
X-GitHub-Login: kenis1108
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## ❌ `nixpkgs-review` result
> Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))
> 
> Command: `nixpkgs-review pr 540738` Commit: [`9363d6b88cd7f3fec9d806c61a6a03f637bca111`](https://github.com/NixOS/nixpkgs/commit/9363d6b88cd7f3fec9d806c61a6a03f637bca111) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9363d6b88cd7f3fec9d806c61a6a03f637bca111..pull/540738/head)) Merge: [`f5c6364e1ba069d41cd30c871523f6a26f313f4d`](https://github.com/NixOS/nixpkgs/commit/f5c6364e1ba069d41cd30c871523f6a26f313f4d)
> 
> Logs: https://github.com/qweered/nixpkgs-review-gha/actions/runs/29154282763/attempts/1
> 
> ### `x86_64-darwin` (sandbox = false)
> ❌ 1 package failed to build:
> * opencode-desktop
> 
> ✅ 1 package built:

Fixed `opencode-desktop` too. The install phase now handles the `dist/mac` output produced on x86_64-darwin, and `nix build .#opencode-desktop` succeeds locally.
