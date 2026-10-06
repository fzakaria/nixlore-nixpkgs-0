From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gfal2: fix build with gcc 16
Date: Tue, 06 Oct 2026 09:12:22 +0000
Message-ID: <570806.c6013107706@nixpkgs.nixlore.dev>
In-Reply-To: <570806@nixpkgs.nixlore.dev>
References: <570806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570806#issuecomment-6013107706
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0ab82d`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0ab82d778a1d560a28162740e63d23dad3e546c))

Command: `nixpkgs-review pr 570806 -a gfal2.tests -a gfal2-util.tests`
Commit: [`16e8f0c338cd55a9ebc454acf576c072acb6f013`](https://github.com/NixOS/nixpkgs/commit/16e8f0c338cd55a9ebc454acf576c072acb6f013) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/16e8f0c338cd55a9ebc454acf576c072acb6f013..pull/570806/head))
Merge: [`7aea33e75a162ffc9fb20edafc258d5489126027`](https://github.com/NixOS/nixpkgs/commit/7aea33e75a162ffc9fb20edafc258d5489126027)

Triggered by @ShamrockLee (44064051)
Logs: https://github.com/ShamrockLee/nixpkgs-review-gha/actions/runs/37440469370/attempts/1

---
### `x86_64-linux`
:white_check_mark: 18 packages built:

- gfal2
- gfal2-util (python314Packages.gfal2-util)
- gfal2-util.tests.test-copy-dir-xrootd
- gfal2-util.tests.test-copy-file-xrootd
- gfal2-util.tests.test-ls-dir-xrootd
- gfal2.tests.gfal2-dcap
- gfal2.tests.gfal2-file
- gfal2.tests.gfal2-http
- gfal2.tests.gfal2-minimal
- gfal2.tests.gfal2-mock
- gfal2.tests.gfal2-sftp
- gfal2.tests.gfal2-xrootd
- python313Packages.gfal2-python
- python313Packages.gfal2-util
- python313Packages.rucio
- python314Packages.gfal2-python
- python314Packages.rucio
- rucio

---
### `aarch64-linux`
:white_check_mark: 18 packages built:

- gfal2
- gfal2-util (python314Packages.gfal2-util)
- gfal2-util.tests.test-copy-dir-xrootd
- gfal2-util.tests.test-copy-file-xrootd
- gfal2-util.tests.test-ls-dir-xrootd
- gfal2.tests.gfal2-dcap
- gfal2.tests.gfal2-file
- gfal2.tests.gfal2-http
- gfal2.tests.gfal2-minimal
- gfal2.tests.gfal2-mock
- gfal2.tests.gfal2-sftp
- gfal2.tests.gfal2-xrootd
- python313Packages.gfal2-python
- python313Packages.gfal2-util
- python313Packages.rucio
- python314Packages.gfal2-python
- python314Packages.rucio
- rucio

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 11 packages failed to build:

- gfal2
- gfal2-util (python314Packages.gfal2-util)
- gfal2-util.tests.test-copy-dir-xrootd
- gfal2-util.tests.test-copy-file-xrootd
- gfal2-util.tests.test-ls-dir-xrootd
- python313Packages.gfal2-python
- python313Packages.gfal2-util
- python313Packages.rucio
- python314Packages.gfal2-python
- python314Packages.rucio
- rucio
:white_check_mark: 5 packages built:

- gfal2.tests.gfal2-file
- gfal2.tests.gfal2-http
- gfal2.tests.gfal2-minimal
- gfal2.tests.gfal2-sftp
- gfal2.tests.gfal2-xrootd
