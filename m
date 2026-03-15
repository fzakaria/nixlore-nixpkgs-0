From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tcia-utils: init at 3.2.1
Date: Sun, 15 Mar 2026 21:31:33 +0000
Message-ID: <491065.r3950671330@nixpkgs.nixlore.dev>
In-Reply-To: <491065@nixpkgs.nixlore.dev>
References: <491065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491065#pullrequestreview-3950671330
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#491065](https://github.com/NixOS/nixpkgs/pull/491065)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 491065`
Commit: [`9727939258f4912d64e0c50a579c2721a07435d9`](https://github.com/NixOS/nixpkgs/commit/9727939258f4912d64e0c50a579c2721a07435d9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9727939258f4912d64e0c50a579c2721a07435d9..pull/491065/head))
Merge: [`fe206b06169bf739b4f24ba11a96420d94371410`](https://github.com/NixOS/nixpkgs/commit/fe206b06169bf739b4f24ba11a96420d94371410)

Logs: https://github.com/mana-byte/nixpkgs-review-gha/actions/runs/23118815395

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.tcia-utils
- python313Packages.tcia-utils.dist
- python314Packages.tcia-utils
- python314Packages.tcia-utils.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.tcia-utils
- python313Packages.tcia-utils.dist
- python314Packages.tcia-utils
- python314Packages.tcia-utils.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.tcia-utils
- python313Packages.tcia-utils.dist
- python314Packages.tcia-utils
- python314Packages.tcia-utils.dist

Error not related to this PR changes.
```
error: Cannot build '/nix/store/iqggxlpdv1y3jhnh5pshlcdi9bh8fk54-arrow-cpp-23.0.0.drv'.
       Reason: builder failed with exit code 8.
       Output paths:
         /nix/store/qi0c0473bisc1kd2nc7h9jg4azv3bxci-arrow-cpp-23.0.0
       Last 25 log lines:
       > 93/97 Test #94: parquet-encryption-test ......................   Passed    2.20 sec
       >       Start 96: parquet-file-deserialize-test
       > 94/97 Test #89: parquet-writer-test ..........................   Passed   12.33 sec
       >       Start 97: parquet-schema-test
       > 95/97 Test #96: parquet-file-deserialize-test ................   Passed    2.02 sec
       > 96/97 Test #97: parquet-schema-test ..........................   Passed    1.79 sec
       > 97/97 Test #95: parquet-encryption-key-management-test .......   Passed    4.80 sec
       >
       > 99% tests passed, 1 tests failed out of 97
       >
       > Label Time Summary:
       > arrow-compute-tests    =  48.55 sec*proc (15 tests)
       > arrow-tests            = 208.83 sec*proc (41 tests)
       > arrow_acero            =  67.50 sec*proc (14 tests)
       > arrow_dataset          = 138.80 sec*proc (14 tests)
       > arrow_substrait        =   2.64 sec*proc (1 test)
       > filesystem             =  35.94 sec*proc (4 tests)
       > parquet-tests          =  46.55 sec*proc (12 tests)
       > unittest               = 512.88 sec*proc (97 tests)
       >
       > Total Test time (real) = 172.07 sec
       >
       > The following tests FAILED:
       >       77 - arrow-azurefs-test (Failed)                       arrow-tests filesystem unittest
       > Errors while running CTest
       For full logs, run:
         nix log /nix/store/iqggxlpdv1y3jhnh5pshlcdi9bh8fk54-arrow-cpp-23.0.0.drv
```
---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.tcia-utils
- python313Packages.tcia-utils.dist
- python314Packages.tcia-utils
- python314Packages.tcia-utils.dist
