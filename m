From: "ShowhyT" <ShowhyT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [Backport release-26.05] gobgp,gobgpd: 4.5.0 -> 4.9.0
Date: Mon, 14 Sep 2026 12:03:22 +0000
Message-ID: <562996.c5663582272@nixpkgs.nixlore.dev>
In-Reply-To: <562996@nixpkgs.nixlore.dev>
References: <562996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562996#issuecomment-5663582272
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`07e0eb6`](https://github.com/Defelo/nixpkgs-review-gha/commit/07e0eb6c90413a67075ba425b609066fb7c5cc55))

Command: `nixpkgs-review pr 562996`
Commit: [`1909807fc48c08bfbe49d89f05c635afcf0145f9`](https://github.com/NixOS/nixpkgs/commit/1909807fc48c08bfbe49d89f05c635afcf0145f9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1909807fc48c08bfbe49d89f05c635afcf0145f9..pull/562996/head))
Merge: [`9e8d608b029c0c66762a89bd17ed29b653f3262a`](https://github.com/NixOS/nixpkgs/commit/9e8d608b029c0c66762a89bd17ed29b653f3262a)

Logs: https://github.com/ShowhyT/nixpkgs-review-gha/actions/runs/34839181535/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- gobgp
- gobgpd

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- gobgp
- gobgpd

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- gobgp

  :white_check_mark: 1 package built:

- gobgpd

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- gobgp
- gobgpd

gobgp
```
gobgp> Building subPackage ./cmd/gobgp
  gobgp> # crypto/internal/boring/sig
  gobgp> fatal error: float64nan3
  gobgp> runtime: panic before malloc heap initialized
  gobgp> 
  gobgp> runtime stack:
  gobgp> runtime.throw({0x5af46e6?, 0x10825d0f0?})
  gobgp>  runtime/panic.go:1229 +0x48 fp=0x210bb2150 sp=0x210bb2120 pc=0x594ba68
  gobgp> runtime.check()
  gobgp>  runtime/runtime1.go:265 +0x26c fp=0x210bb2190 sp=0x210bb2150 pc=0x592c4cc
  gobgp> runtime.rt0_go()
  gobgp>  runtime/asm_amd64.s:365 +0x105 fp=0x210bb2198 sp=0x210bb2190 pc=0x5950645
  error: Cannot build '/nix/store/1318mcd91x1mzs775f0fsl9l3d6xk6sm-gobgp-4.9.0.drv'.
         Reason: builder failed with exit code 1.
         Output paths:
           /nix/store/vx49a8m2d8lypg0bdgssy7188yrag7p7-gobgp-4.9.0
         Last 18 log lines:
         > Running phase: unpackPhase
         > unpacking source archive /nix/store/sl7dr3704zcrmnwg6i25fcm3sih2l7jq-source
         > source root is source
         > Running phase: patchPhase
         > Running phase: configurePhase
         > Running phase: buildPhase
         > Building subPackage ./cmd/gobgp
         > # crypto/internal/boring/sig
         > fatal error: float64nan3
         > runtime: panic before malloc heap initialized
         >
         > runtime stack:
         > runtime.throw({0x5af46e6?, 0x10825d0f0?})
         >      runtime/panic.go:1229 +0x48 fp=0x210bb2150 sp=0x210bb2120 pc=0x594ba68
         > runtime.check()
         >  runtime/runtime1.go:265 +0x26c fp=0x210bb2190 sp=0x210bb2150 pc=0x592c4cc
         > runtime.rt0_go()
         >      runtime/asm_amd64.s:365 +0x105 fp=0x210bb2198 sp=0x210bb2190 pc=0x5950645
         For full logs, run:
           nix log /nix/store/1318mcd91x1mzs775f0fsl9l3d6xk6sm-gobgp-4.9.0.drv
```
