From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-tuwunel: run tests in debug profile
Date: Thu, 25 Jun 2026 15:57:34 +0000
Message-ID: <528878.r4572697380@nixpkgs.nixlore.dev>
In-Reply-To: <528878@nixpkgs.nixlore.dev>
References: <528878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528878#pullrequestreview-4572697380
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I won't be ablt to test it in aarch64-linux so soon

```
╰─λ ./results/matrix-tuwunel-x86_64-linux/bin/tuwunel --version
tuwunel 1.7.1

╰─λ du -h (readlink ./results/matrix-tuwunel-x86_64-linux)
51M     /nix/store/4j2wncgw94ah3ixd33zg6fbpynwgllrr-matrix-tuwunel-1.7.1/bin
51M     /nix/store/4j2wncgw94ah3ixd33zg6fbpynwgllrr-matrix-tuwunel-1.7.1`
```

Reviewed-by: PedroHLC <PedroHLC@users.noreply.github.com>
