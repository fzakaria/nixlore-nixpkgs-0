From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] intel-oneapi-toolkit: 2026.0.0.198 -> 2026.0.1.27
Date: Thu, 25 Jun 2026 16:20:03 +0000
Message-ID: <535322.c4801789770@nixpkgs.nixlore.dev>
In-Reply-To: <535322@nixpkgs.nixlore.dev>
References: <535322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535322#issuecomment-4801789770
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EDIT: Nevermind, I forgot nixpkgs-review-gha doesn't work with the `bwrap` in this derivation

~~## :x: `nixpkgs-review` result~~

~~Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`620301f`](https://github.com/Defelo/nixpkgs-review-gha/commit/620301f0c7cab80fc75b3bd4ac8e05d5c8e1d561))~~

~~Command: `nixpkgs-review pr 535322 -a intel-oneapi-toolkit.tests.mkl-libs -a intel-oneapi-toolkit.tests.all-binaries-run -a intel-oneapi-toolkit.tests.sycl-compile -a intel-oneapi-toolkit.tests.headers-available -a intel-oneapi-toolkit.tests.c-compile -a intel-oneapi-toolkit.tests.openmp-compile`
Commit: [`671123705f14f443e89353053b4eefb7f1a0e2dc`](https://github.com/NixOS/nixpkgs/commit/671123705f14f443e89353053b4eefb7f1a0e2dc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/671123705f14f443e89353053b4eefb7f1a0e2dc..pull/535322/head))
Merge: [`4fcf8d7c3095712b10278ce58176b697c1e3f280`](https://github.com/NixOS/nixpkgs/commit/4fcf8d7c3095712b10278ce58176b697c1e3f280)~~

~~Logs: https://github.com/kilyanni/nixpkgs-review-gha/actions/runs/28184049021/attempts/1~~

---
### `x86_64-linux`

  :x: 7 packages failed to build:

- intel-oneapi-toolkit
- intel-oneapi-toolkit.tests.all-binaries-run
- intel-oneapi-toolkit.tests.c-compile
- intel-oneapi-toolkit.tests.headers-available
- intel-oneapi-toolkit.tests.mkl-libs
- intel-oneapi-toolkit.tests.openmp-compile
- intel-oneapi-toolkit.tests.sycl-compile

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*~~
