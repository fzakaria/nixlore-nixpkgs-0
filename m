From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdma-core: fix Python discovery when cross compiling
Date: Wed, 14 Oct 2026 20:17:12 +0000
Message-ID: <572620.r5524100084@nixpkgs.nixlore.dev>
In-Reply-To: <572620@nixpkgs.nixlore.dev>
References: <572620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572620#pullrequestreview-5524100084
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on `x86_64-linux` as well as `pkgsCross.armv7l-hf-multiplatform.rdma-core` and `pkgsCross.riscv64.rdma-core`.
In the future, please consider basing staging PRs against `git merge-base origin/master origin/staging` to reduce the amount of necessary rebuilds

Edit: and of course, `pythonOnBuildForHost` is correct here, good catch!

Reviewed-by: hesiod <hesiod@users.noreply.github.com>
