From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gperftools: 2.15 -> 2.17
Date: Sat, 09 Aug 2025 15:25:24 +0000
Message-ID: <431675.c3171687048@nixpkgs.nixlore.dev>
In-Reply-To: <431675@nixpkgs.nixlore.dev>
References: <431675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431675#issuecomment-3171687048
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am confused, `arrow-cpp` should have nothing to do with `gperftools`:
```
nixpkgs ❯ nix why-depends .#arrow-cpp .#gperftools --derivation
'git+file:///home/grimmauld/coding/nixpkgs#arrow-cpp' does not depend on 'git+file:///home/grimmauld/coding/nixpkgs#gperftools'

on  gperftools_2_17 [$] in bash took 15s
nixpkgs ❯ nix why-depends .#gperftools .#arrow-cpp --derivation
'git+file:///home/grimmauld/coding/nixpkgs#gperftools' does not depend on 'git+file:///home/grimmauld/coding/nixpkgs#arrow-cpp'

on  gperftools_2_17 [$] in bash
nixpkgs ❯
```
