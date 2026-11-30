From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] casacore: fix build with libc++
Date: Mon, 30 Nov 2026 22:59:49 +0000
Message-ID: <595082.c7294579489@nixpkgs.nixlore.dev>
In-Reply-To: <595082@nixpkgs.nixlore.dev>
References: <595082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595082#issuecomment-7294579489
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 595082`
Commit: [`8417d447d14539b3c41683c7f4a659b4b92132d5`](https://github.com/NixOS/nixpkgs/commit/8417d447d14539b3c41683c7f4a659b4b92132d5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8417d447d14539b3c41683c7f4a659b4b92132d5..pull/595082/head))
Merge: [`7aa82c041c411d666b0d44eb9ec78dff59c27f2b`](https://github.com/NixOS/nixpkgs/commit/7aa82c041c411d666b0d44eb9ec78dff59c27f2b)

Triggered by @NickCao (15247171)
Logs: https://github.com/NickCao/nixpkgs-review-gha/actions/runs/46514573505/attempts/5

---
### `x86_64-linux`
:x: 4 packages failed to build:

- python313Packages.casatools
- python314Packages.casatools
- python314Packages.casatasks
- python313Packages.casatasks
:white_check_mark: 2 packages built:

- casacore
- casacpp

---
### `aarch64-linux`
:x: 4 packages failed to build:

- python313Packages.casatools
- python314Packages.casatools
- python313Packages.casatasks
- python314Packages.casatasks
:white_check_mark: 2 packages built:

- casacore
- casacpp

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 5 packages failed to build:

- casacpp
- python313Packages.casatasks
- python313Packages.casatools
- python314Packages.casatasks
- python314Packages.casatools
:white_check_mark: 1 package built:

- casacore
