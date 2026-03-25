From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailutils: 3.19 -> 3.21
Date: Wed, 25 Mar 2026 14:55:32 +0000
Message-ID: <502793.c4127264985@nixpkgs.nixlore.dev>
In-Reply-To: <502793@nixpkgs.nixlore.dev>
References: <502793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502793#issuecomment-4127264985
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could also check whether your /etc/passwd does actually contain quotes:
```bash
nix-build -E 'with import <nixpkgs> {}; stdenv.mkDerivation { name = "test"; buildCommand = "cat /etc/passwd > $out"; }'
```
