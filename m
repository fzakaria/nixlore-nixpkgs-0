From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminusdb: fix fetchCargoVendor path
Date: Tue, 24 Mar 2026 17:29:35 +0000
Message-ID: <503048.c4120058931@nixpkgs.nixlore.dev>
In-Reply-To: <503048@nixpkgs.nixlore.dev>
References: <503048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503048#issuecomment-4120058931
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran my integration test harness too (exited 0)
```bash
nix build --no-link --print-out-paths github:thunze/nixpkgs/terminusdb-fix#terminusdb.tests.upstream-integration
# /nix/store/73fp8hbyzr2axpd3lay9yjynh2pfvk59-terminusdb-tests-12.0.4
```

Would be great if `nixpkgs-review-gha` did it automatically.
