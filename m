From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lctime: 0.0.27 -> 0.0.28; use finalAttrs & add changelog
Date: Tue, 20 Jan 2026 16:42:42 +0000
Message-ID: <481954.c3773885167@nixpkgs.nixlore.dev>
In-Reply-To: <481954@nixpkgs.nixlore.dev>
References: <481954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481954#issuecomment-3773885167
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ### `x86_64-darwin` (sandbox = relaxed)
> ❌ 2 packages failed to build:
> 
> 
> ### `aarch64-darwin` (sandbox = relaxed)
> ❌ 2 packages failed to build:

This is caused by a [dependency failure of `python3Packages.klayout`](https://hydra.nixos.org/build/318114230) (see [logs](https://github.com/eljamm/nixpkgs-review-gha/actions/runs/21174405077/job/60899167137#step:6:40099)). I think this is probably good to merge since everything seems fine on Linux.
