From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.swh-core: 4.6.1 -> 4.6.2
Date: Wed, 27 May 2026 08:12:27 +0000
Message-ID: <524599.c4552704048@nixpkgs.nixlore.dev>
In-Reply-To: <524599@nixpkgs.nixlore.dev>
References: <524599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524599#issuecomment-4552704048
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 524599`
Commit: [`c46032d49d8d864ef869ae5f8f6d8b0bcd9b7797`](https://github.com/NixOS/nixpkgs/commit/c46032d49d8d864ef869ae5f8f6d8b0bcd9b7797) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c46032d49d8d864ef869ae5f8f6d8b0bcd9b7797..pull/524599/head))
Merge: [`87b421330f0041b5c9212ce9dc164030eebd7c16`](https://github.com/NixOS/nixpkgs/commit/87b421330f0041b5c9212ce9dc164030eebd7c16)

Logs: https://github.com/drupol/nixpkgs-review-gha/actions/runs/26493140908

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- python314Packages.swh-export
- python314Packages.swh-scheduler
- python314Packages.swh-storage

  :white_check_mark: 16 packages built:

- python313Packages.swh-auth
- python313Packages.swh-core
- python313Packages.swh-export
- python313Packages.swh-journal
- python313Packages.swh-objstorage
- python313Packages.swh-scanner
- python313Packages.swh-scheduler
- python313Packages.swh-storage
- python313Packages.swh-web-client
- python314Packages.swh-auth
- python314Packages.swh-core
- python314Packages.swh-journal
- python314Packages.swh-objstorage
- python314Packages.swh-scanner
- python314Packages.swh-web-client
- swh

---

python314Packages.swh-storage
<pre>    types_in_help = re.findall(&quot;--type [[]([a-z_|]+)[]]&quot;, result.output)

swh/storage/tests/test_backfill.py: 53 warnings
  /build/source/swh/storage/writer.py:36: DeprecationWarning: Use the enum value instead of string
    if object_type == &quot;hash_colliding_content&quot;:

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED swh/storage/tests/masking/test_proxy_masking.py::TestStorage::test_release_get_random - AssertionError
= 1 failed, 2777 passed, 46 skipped, 5 xfailed, 3 xpassed, 60 warnings in 243.88s (0:04:03) =
stopping postgresql
waiting for server to shut down....2026-05-27 05:50:57.911 UTC [805] LOG:  received fast shutdown request
2026-05-27 05:50:57.921 UTC [805] LOG:  aborting any active transactions
2026-05-27 05:50:57.924 UTC [805] LOG:  background worker &quot;logical replication launcher&quot; (PID 811) exited with exit code 1
2026-05-27 05:50:57.930 UTC [806] LOG:  shutting down
2026-05-27 05:50:57.933 UTC [806] LOG:  checkpoint starting: shutdown immediate
2026-05-27 05:50:58.355 UTC [806] LOG:  checkpoint complete: wrote 977 buffers (6.0%); 0 WAL file(s) added, 0 removed, 0 recycled; write=0.187 s, sync=0.221 s, total=0.425 s; sync files=317, longest=0.007 s, average=0.001 s; distance=4529 kB, estimate=4529 kB; lsn=0/1958ED0, redo lsn=0/1958ED0
2026-05-27 05:50:58.364 UTC [805] LOG:  database system is shut down
 done
server stopped</pre>

---
### `aarch64-linux`

  :white_check_mark: 19 packages built:

- python313Packages.swh-auth
- python313Packages.swh-core
- python313Packages.swh-export
- python313Packages.swh-journal
- python313Packages.swh-objstorage
- python313Packages.swh-scanner
- python313Packages.swh-scheduler
- python313Packages.swh-storage
- python313Packages.swh-web-client
- python314Packages.swh-auth
- python314Packages.swh-core
- python314Packages.swh-export
- python314Packages.swh-journal
- python314Packages.swh-objstorage
- python314Packages.swh-scanner
- python314Packages.swh-scheduler
- python314Packages.swh-storage
- python314Packages.swh-web-client
- swh

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 19 packages built:

- python313Packages.swh-auth
- python313Packages.swh-core
- python313Packages.swh-export
- python313Packages.swh-journal
- python313Packages.swh-objstorage
- python313Packages.swh-scanner
- python313Packages.swh-scheduler
- python313Packages.swh-storage
- python313Packages.swh-web-client
- python314Packages.swh-auth
- python314Packages.swh-core
- python314Packages.swh-export
- python314Packages.swh-journal
- python314Packages.swh-objstorage
- python314Packages.swh-scanner
- python314Packages.swh-scheduler
- python314Packages.swh-storage
- python314Packages.swh-web-client
- swh

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 19 packages built:

- python313Packages.swh-auth
- python313Packages.swh-core
- python313Packages.swh-export
- python313Packages.swh-journal
- python313Packages.swh-objstorage
- python313Packages.swh-scanner
- python313Packages.swh-scheduler
- python313Packages.swh-storage
- python313Packages.swh-web-client
- python314Packages.swh-auth
- python314Packages.swh-core
- python314Packages.swh-export
- python314Packages.swh-journal
- python314Packages.swh-objstorage
- python314Packages.swh-scanner
- python314Packages.swh-scheduler
- python314Packages.swh-storage
- python314Packages.swh-web-client
- swh
