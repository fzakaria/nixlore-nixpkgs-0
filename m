From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cvxopt: cleanup, fix CUDA build
Date: Wed, 09 Dec 2026 10:49:25 +0000
Message-ID: <599626.c7548547243@nixpkgs.nixlore.dev>
In-Reply-To: <599626@nixpkgs.nixlore.dev>
References: <599626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599626#issuecomment-7548547243
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 599626 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `89e29222de8c38e50e7c800fe79ac1d4d8e6fc24`

---
### `x86_64-linux`

  ❌ 6 packages failed to build:

- python314Packages.qpsolvers
- python313Packages.qpsolvers
- python314Packages.mim-solvers
- python313Packages.mim-solvers
- sageWithDoc
- sage

  ✅ 20 packages built:

- python314Packages.cvxopt
- python313Packages.cvxopt
- python313Packages.picos
- python313Packages.control
- python314Packages.control
- python314Packages.cvxpy
- python314Packages.picos
- python313Packages.cvxpy
- python313Packages.osqp
- python314Packages.pepit
- python313Packages.pepit
- python314Packages.qutip
- python314Packages.osqp
- python313Packages.qutip
- python314Packages.scikit-survival
- python313Packages.scikit-survival
- python313Packages.jaxopt
- python314Packages.jaxopt
- python313Packages.brax
- python313Packages.evosax
