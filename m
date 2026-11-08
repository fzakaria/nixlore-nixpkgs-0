From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blint: 3.0.5 -> 4.0.1; python3Packages.{multi-demangle, wasm-tools}: init
Date: Sun, 08 Nov 2026 11:50:46 +0000
Message-ID: <584909.c6721123362@nixpkgs.nixlore.dev>
In-Reply-To: <584909@nixpkgs.nixlore.dev>
References: <584909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584909#issuecomment-6721123362
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ### `aarch64-linux`
> ❌ 7 packages failed to build:

[Dependency failure](https://github.com/eljamm/nixpkgs-review-gha/actions/runs/42476571785/job/128719170655#step:6:5253).

> ### `x86_64-linux`
> ❌ 1 package failed to build:
> 
>     * nixosTests.blint

I can reproduce this locally. Dunno why [`uid-range` is needed here](https://github.com/eljamm/nixpkgs-review-gha/actions/runs/42476571785/job/128719170655#step:6:5253) ...
