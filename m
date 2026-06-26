From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hadoop, hbase: upgrade package versions and jdk
Date: Fri, 26 Jun 2026 00:03:20 +0000
Message-ID: <529184.r4575866468@nixpkgs.nixlore.dev>
In-Reply-To: <529184@nixpkgs.nixlore.dev>
References: <529184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529184#pullrequestreview-4575866468
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Code seems good, and builds correctly

---

## :white_check_mark: `nixpkgs-review` result for [#529184](https://github.com/NixOS/nixpkgs/pull/529184)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`620301f`](https://github.com/Defelo/nixpkgs-review-gha/commit/620301f0c7cab80fc75b3bd4ac8e05d5c8e1d561))

Command: `nixpkgs-review pr 529184`
Commit: [`21afcd41d898e027013be9020aee85cf3607e838`](https://github.com/NixOS/nixpkgs/commit/21afcd41d898e027013be9020aee85cf3607e838) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/21afcd41d898e027013be9020aee85cf3607e838..pull/529184/head))
Merge: [`560731bccbe9fbc8dd48df920cf5a18b02579c8a`](https://github.com/NixOS/nixpkgs/commit/560731bccbe9fbc8dd48df920cf5a18b02579c8a)

Logs: https://github.com/SkohTV/nixpkgs-review-gha/actions/runs/28207840199/attempts/1

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 16 packages built:

- hadoop (hadoop3, hadoop_3_5)
- hadoop2
- hadoop_3_3
- hadoop_3_4
- hbase (hbase2, hbase_2_6)
- hbase3 (hbase_3_0)
- hbase_2_4
- hbase_2_5
- pig
- python313Packages.dask-yarn
- python313Packages.skein
- python314Packages.dask-yarn
- python314Packages.skein
- spark (spark4, spark_4_0)
- spark3 (spark_3_5)
- spark_3_4

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 15 packages built:

- hadoop (hadoop3, hadoop_3_5)
- hadoop_3_3
- hadoop_3_4
- hbase (hbase2, hbase_2_6)
- hbase3 (hbase_3_0)
- hbase_2_4
- hbase_2_5
- pig
- python313Packages.dask-yarn
- python313Packages.skein
- python314Packages.dask-yarn
- python314Packages.skein
- spark (spark4, spark_4_0)
- spark3 (spark_3_5)
- spark_3_4

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 8 packages built:

- hadoop (hadoop3, hadoop_3_5)
- hadoop_3_3
- hadoop_3_4
- python313Packages.skein
- python314Packages.skein
- spark (spark4, spark_4_0)
- spark3 (spark_3_5)
- spark_3_4

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 10 packages built:

- hadoop (hadoop3, hadoop_3_5)
- hadoop_3_3
- hadoop_3_4
- python313Packages.dask-yarn
- python313Packages.skein
- python314Packages.dask-yarn
- python314Packages.skein
- spark (spark4, spark_4_0)
- spark3 (spark_3_5)
- spark_3_4

Reviewed-by: SkohTV <SkohTV@users.noreply.github.com>
