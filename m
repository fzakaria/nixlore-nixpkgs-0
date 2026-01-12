From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: add missing `in` keyword in for loop
Date: Mon, 12 Jan 2026 13:38:17 +0000
Message-ID: <479336.c3738597332@nixpkgs.nixlore.dev>
In-Reply-To: <479336@nixpkgs.nixlore.dev>
References: <479336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479336#issuecomment-3738597332
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ### `x86_64-linux`
> ❌ 1 package failed to build:
> 
>     * ghidra-extensions.gnudisassembler

This was [already broken](https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.ghidra-extensions.gnudisassembler.x86_64-linux), before.

> ### `aarch64-darwin` (sandbox = relaxed)
> ❌ 12 packages failed to build:

Not sure why, but the build [fails to connect to the gradle daemon](https://github.com/eljamm/nixpkgs-review-gha/actions/runs/20921075767/job/60106494908#step:4:1340).

As far this PR goes, I think we can merge this since it fixes the build for Linux. The other failures can be fixed in followups.
