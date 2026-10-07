From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] gfal2: fix enablePluginStatus.dcap (don't rely on dcap.meta.broken)
Date: Wed, 07 Oct 2026 11:45:07 +0000
Message-ID: <571280.c6037212096@nixpkgs.nixlore.dev>
In-Reply-To: <571280@nixpkgs.nixlore.dev>
References: <571280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571280#issuecomment-6037212096
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0ab82d`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0ab82d778a1d560a28162740e63d23dad3e546c))

Command: `nixpkgs-review pr 571280 -a gfal2.tests -a gfal2-util.tests`
Commit: [`895139f1127dd35a9b3cebefb95c1007622c21f2`](https://github.com/NixOS/nixpkgs/commit/895139f1127dd35a9b3cebefb95c1007622c21f2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/895139f1127dd35a9b3cebefb95c1007622c21f2..pull/571280/head))
Merge: [`9c0064b506e9f667144855df74870db4b91de8df`](https://github.com/NixOS/nixpkgs/commit/9c0064b506e9f667144855df74870db4b91de8df)

Triggered by @ShamrockLee (44064051)
Logs: https://github.com/ShamrockLee/nixpkgs-review-gha/actions/runs/37615535426/attempts/1

---
### `x86_64-linux`
:white_check_mark: 10 packages built:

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

---
### `aarch64-linux`
:white_check_mark: 10 packages built:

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

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 8 packages built:

- gfal2-util.tests.test-copy-dir-xrootd
- gfal2-util.tests.test-copy-file-xrootd
- gfal2-util.tests.test-ls-dir-xrootd
- gfal2.tests.gfal2-file
- gfal2.tests.gfal2-http
- gfal2.tests.gfal2-minimal
- gfal2.tests.gfal2-sftp
- gfal2.tests.gfal2-xrootd
