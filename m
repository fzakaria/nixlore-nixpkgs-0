From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fortran-fpm: 0.11.0 -> 0.13.0
Date: Sun, 05 Apr 2026 05:08:05 +0000
Message-ID: <506818.r4059114710@nixpkgs.nixlore.dev>
In-Reply-To: <506818@nixpkgs.nixlore.dev>
References: <506818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506818#pullrequestreview-4059114710
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still got a hash mismatch when trying to build the checkout:

```
error: hash mismatch in fixed-output derivation '/nix/store/c4p61210fi7pm7i8i0j8qfrnk1c00cwx-fpm-0.13.0.F90.drv':
         specified: sha256-kF2J/D1e0u/QwGSINOOQpDnxBSvbbfvTx1GHFZ0HuCQ=
            got:    sha256-ABz/bPEUXyFbqgiIuieswGzqMKibedGovpfbP/+8jNI=
```
