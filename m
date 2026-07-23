From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Merge coq-modules and rocq-modules derivations
Date: Thu, 23 Jul 2026 14:20:39 +0000
Message-ID: <541797.c5059528457@nixpkgs.nixlore.dev>
In-Reply-To: <541797@nixpkgs.nixlore.dev>
References: <541797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541797#issuecomment-5059528457
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, this is still broken:

```
% nix-build -A coqPackages_8_20.mathcomp-boot
[...]
COQC eqtype.v
File "./eqtype.v", line 3, characters 0-34:
Error:
Compiled library HB.structures (in file /nix/store/0wqkgb1684y0i0bh477yvmnqyqqlla0f-coq8.20-hierarchy-builder-1.9.1/lib/coq/8.20/user-contrib/HB/structures.vo) makes inconsistent assumptions over library Coq.Init.Prelude
```
