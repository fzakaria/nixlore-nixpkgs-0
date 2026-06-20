From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deno: add riscv64-linux support
Date: Sat, 20 Jun 2026 11:58:09 +0000
Message-ID: <533574.c4757662814@nixpkgs.nixlore.dev>
In-Reply-To: <533574@nixpkgs.nixlore.dev>
References: <533574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533574#issuecomment-4757662814
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this PR, I wanted to do something similar.
Unfortunately, I cannot build this with nixpkgs-review-gha, the bootstrap repeatedly segfaults: https://github.com/Mynacol/nixpkgs-review-gha/actions/runs/27870008506/job/82480924279#step:6:1555

If you get this to build on riscv64-linux (also try the tests if you are at it), I gladly approve this PR.
