From: "TheOddler" <TheOddler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vortex: init at 2.4.0
Date: Fri, 17 Jul 2026 21:08:01 +0000
Message-ID: <491344.c5007488115@nixpkgs.nixlore.dev>
In-Reply-To: <491344@nixpkgs.nixlore.dev>
References: <491344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491344#issuecomment-5007488115
X-GitHub-Login: TheOddler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the pinned hash is no longer correct, I'm getting:

```
error: hash mismatch in fixed-output derivation '/nix/store/fr7bfs4g2pw8kf6s3zqxsp0s89hi42aa-vortex-pnpm-deps.drv':
         specified: sha256-0qTAS/wF/V3vB6E0EjmCQXeemAa8mhtepCEuJKeQivo=
            got:    sha256-Rv1rnKxrZGX+5SQ1MxKuj9rzLAiUjG3TDZDAfjNM1g0=
```
