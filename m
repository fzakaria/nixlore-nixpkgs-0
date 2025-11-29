From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cassandra-driver: 3.29.2 -> 3.29.3
Date: Sat, 29 Nov 2025 11:36:40 +0000
Message-ID: <464382.c3591596659@nixpkgs.nixlore.dev>
In-Reply-To: <464382@nixpkgs.nixlore.dev>
References: <464382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464382#issuecomment-3591596659
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 464382`
Commit: [`e47ef628efa7c0b416df31300fb466b6231e851e`](https://github.com/NixOS/nixpkgs/commit/e47ef628efa7c0b416df31300fb466b6231e851e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e47ef628efa7c0b416df31300fb466b6231e851e..pull/464382/head))
Merge: [`0dcf35ca134ecf3c2fa58e4905093a0603613259`](https://github.com/NixOS/nixpkgs/commit/0dcf35ca134ecf3c2fa58e4905093a0603613259)

Logs: https://github.com/Hythera/nixpkgs-review-gha/actions/runs/19783137460

---
### `x86_64-linux`

  :white_check_mark: 22 packages built:

- cassandra (cassandra_4)
- python312Packages.cassandra-driver
- python312Packages.cassandra-driver.dist
- python312Packages.swh-export
- python312Packages.swh-export.dist
- python312Packages.swh-objstorage
- python312Packages.swh-objstorage.dist
- python312Packages.swh-scheduler
- python312Packages.swh-scheduler.dist
- python312Packages.swh-storage
- python312Packages.swh-storage.dist
- python313Packages.cassandra-driver
- python313Packages.cassandra-driver.dist
- python313Packages.swh-export
- python313Packages.swh-export.dist
- python313Packages.swh-objstorage
- python313Packages.swh-objstorage.dist
- python313Packages.swh-scheduler
- python313Packages.swh-scheduler.dist
- python313Packages.swh-storage
- python313Packages.swh-storage.dist
- swh

---
### `aarch64-linux`

  :white_check_mark: 22 packages built:

- cassandra (cassandra_4)
- python312Packages.cassandra-driver
- python312Packages.cassandra-driver.dist
- python312Packages.swh-export
- python312Packages.swh-export.dist
- python312Packages.swh-objstorage
- python312Packages.swh-objstorage.dist
- python312Packages.swh-scheduler
- python312Packages.swh-scheduler.dist
- python312Packages.swh-storage
- python312Packages.swh-storage.dist
- python313Packages.cassandra-driver
- python313Packages.cassandra-driver.dist
- python313Packages.swh-export
- python313Packages.swh-export.dist
- python313Packages.swh-objstorage
- python313Packages.swh-objstorage.dist
- python313Packages.swh-scheduler
- python313Packages.swh-scheduler.dist
- python313Packages.swh-storage
- python313Packages.swh-storage.dist
- swh

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 5 packages failed to build:

- cassandra (cassandra_4)
- python312Packages.cassandra-driver
- python312Packages.cassandra-driver.dist
- python313Packages.cassandra-driver
- python313Packages.cassandra-driver.dist

---

Error logs: `x86_64-darwin`

python312Packages.cassandra-driver
<pre>tests/unit/test_resultset.py::ResultSetTests::test_iterate_then_index
tests/unit/test_resultset.py::ResultSetTests::test_iterate_then_index
tests/unit/test_resultset.py::ResultSetTests::test_iterate_then_index
  /nix/build/nix-9024-1995108760/source/tests/unit/test_resultset.py:108: DeprecationWarning: ResultSet indexing support will be removed in 4.0. Consider using ResultSet.one() to get a single row.
    rs[0]

tests/unit/test_resultset.py::ResultSetTests::test_iterate_then_index
  /nix/build/nix-9024-1995108760/source/tests/unit/test_resultset.py:111: DeprecationWarning: ResultSet indexing support will be removed in 4.0. Consider using ResultSet.one() to get a single row.
    rs[0]

tests/unit/test_resultset.py::ResultSetTests::test_list_non_paged
  /nix/build/nix-9024-1995108760/source/tests/unit/test_resultset.py:58: DeprecationWarning: ResultSet indexing support will be removed in 4.0. Consider using ResultSet.one() to get a single row.
    self.assertEqual(rs[i], expected[i])

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/unit/test_cluster.py::ClusterTest::test_tuple_for_contact_points - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/unit/test_policies.py::WhiteListRoundRobinPolicyTest::test_hosts_with_hostname - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/unit/test_policies.py::AddressTranslatorTest::test_ec2_multi_region_translator - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
= 3 failed, 611 passed, 14 skipped, 2 deselected, 1274 warnings in 65.01s (0:01:05) =</pre>

python313Packages.cassandra-driver
<pre>tests/unit/test_resultset.py::ResultSetTests::test_iterate_then_index
tests/unit/test_resultset.py::ResultSetTests::test_iterate_then_index
tests/unit/test_resultset.py::ResultSetTests::test_iterate_then_index
  /nix/build/nix-9024-1995108761/source/tests/unit/test_resultset.py:108: DeprecationWarning: ResultSet indexing support will be removed in 4.0. Consider using ResultSet.one() to get a single row.
    rs[0]

tests/unit/test_resultset.py::ResultSetTests::test_iterate_then_index
  /nix/build/nix-9024-1995108761/source/tests/unit/test_resultset.py:111: DeprecationWarning: ResultSet indexing support will be removed in 4.0. Consider using ResultSet.one() to get a single row.
    rs[0]

tests/unit/test_resultset.py::ResultSetTests::test_list_non_paged
  /nix/build/nix-9024-1995108761/source/tests/unit/test_resultset.py:58: DeprecationWarning: ResultSet indexing support will be removed in 4.0. Consider using ResultSet.one() to get a single row.
    self.assertEqual(rs[i], expected[i])

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/unit/test_cluster.py::ClusterTest::test_tuple_for_contact_points - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/unit/test_policies.py::WhiteListRoundRobinPolicyTest::test_hosts_with_hostname - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/unit/test_policies.py::AddressTranslatorTest::test_ec2_multi_region_translator - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
= 3 failed, 611 passed, 14 skipped, 2 deselected, 1273 warnings in 63.73s (0:01:03) =</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 5 packages failed to build:

- cassandra (cassandra_4)
- python312Packages.cassandra-driver
- python312Packages.cassandra-driver.dist
- python313Packages.cassandra-driver
- python313Packages.cassandra-driver.dist

---

Error logs: `aarch64-darwin`

python312Packages.cassandra-driver
<pre>tests/unit/test_resultset.py::ResultSetTests::test_iterate_then_index
tests/unit/test_resultset.py::ResultSetTests::test_iterate_then_index
tests/unit/test_resultset.py::ResultSetTests::test_iterate_then_index
  /nix/build/nix-8784-1412062270/source/tests/unit/test_resultset.py:108: DeprecationWarning: ResultSet indexing support will be removed in 4.0. Consider using ResultSet.one() to get a single row.
    rs[0]

tests/unit/test_resultset.py::ResultSetTests::test_iterate_then_index
  /nix/build/nix-8784-1412062270/source/tests/unit/test_resultset.py:111: DeprecationWarning: ResultSet indexing support will be removed in 4.0. Consider using ResultSet.one() to get a single row.
    rs[0]

tests/unit/test_resultset.py::ResultSetTests::test_list_non_paged
  /nix/build/nix-8784-1412062270/source/tests/unit/test_resultset.py:58: DeprecationWarning: ResultSet indexing support will be removed in 4.0. Consider using ResultSet.one() to get a single row.
    self.assertEqual(rs[i], expected[i])

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/unit/test_cluster.py::ClusterTest::test_tuple_for_contact_points - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/unit/test_policies.py::WhiteListRoundRobinPolicyTest::test_hosts_with_hostname - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/unit/test_policies.py::AddressTranslatorTest::test_ec2_multi_region_translator - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
=== 3 failed, 611 passed, 14 skipped, 2 deselected, 1274 warnings in 43.66s ====</pre>

python313Packages.cassandra-driver
<pre>tests/unit/test_resultset.py::ResultSetTests::test_iterate_then_index
tests/unit/test_resultset.py::ResultSetTests::test_iterate_then_index
tests/unit/test_resultset.py::ResultSetTests::test_iterate_then_index
  /nix/build/nix-8784-1412062271/source/tests/unit/test_resultset.py:108: DeprecationWarning: ResultSet indexing support will be removed in 4.0. Consider using ResultSet.one() to get a single row.
    rs[0]

tests/unit/test_resultset.py::ResultSetTests::test_iterate_then_index
  /nix/build/nix-8784-1412062271/source/tests/unit/test_resultset.py:111: DeprecationWarning: ResultSet indexing support will be removed in 4.0. Consider using ResultSet.one() to get a single row.
    rs[0]

tests/unit/test_resultset.py::ResultSetTests::test_list_non_paged
  /nix/build/nix-8784-1412062271/source/tests/unit/test_resultset.py:58: DeprecationWarning: ResultSet indexing support will be removed in 4.0. Consider using ResultSet.one() to get a single row.
    self.assertEqual(rs[i], expected[i])

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/unit/test_cluster.py::ClusterTest::test_tuple_for_contact_points - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/unit/test_policies.py::WhiteListRoundRobinPolicyTest::test_hosts_with_hostname - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/unit/test_policies.py::AddressTranslatorTest::test_ec2_multi_region_translator - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
=== 3 failed, 611 passed, 14 skipped, 2 deselected, 1273 warnings in 43.42s ====</pre>
