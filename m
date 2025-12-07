From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.smtpdfix: 0.5.2 -> 0.5.3
Date: Sun, 07 Dec 2025 00:18:16 +0000
Message-ID: <464797.c3621404232@nixpkgs.nixlore.dev>
In-Reply-To: <464797@nixpkgs.nixlore.dev>
References: <464797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464797#issuecomment-3621404232
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 464797`
Commit: `4e769c9c1b732721ac52443e19fabcda57d03ca2`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- irrd
- irrd.dist

  :white_check_mark: 8 packages built:

- python312Packages.pytest-smtpd
- python312Packages.pytest-smtpd.dist
- python312Packages.smtpdfix
- python312Packages.smtpdfix.dist
- python313Packages.pytest-smtpd
- python313Packages.pytest-smtpd.dist
- python313Packages.smtpdfix
- python313Packages.smtpdfix.dist

---

Error logs: `x86_64-linux`

irrd
<pre>
irrd/storage/tests/test_database.py::TestDatabaseHandlerLive::test_rpki_status_storage
  /build/source/irrd/storage/tests/test_database.py:841: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
    dh.delete_journal_entries_before_date(datetime.utcnow(), &quot;TEST&quot;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED irrd/mirroring/tests/test_scheduler.py::TestMirrorScheduler::test_scheduler_runs_rpsl_import - AssertionError: assert 1 == 0
FAILED irrd/scripts/tests/test_irrd_control.py::test_cli - assert 2 == 0
============ 2 failed, 770 passed, 60 warnings in 476.34s (0:07:56) ============
stopping postgresql
waiting for server to shut down....2025-12-07 00:18:08.923 UTC [1196] LOG:  received fast shutdown request
2025-12-07 00:18:08.935 UTC [1196] LOG:  aborting any active transactions
2025-12-07 00:18:08.951 UTC [1196] LOG:  background worker &quot;logical replication launcher&quot; (PID 1202) exited with exit code 1
2025-12-07 00:18:08.952 UTC [1197] LOG:  shutting down
2025-12-07 00:18:08.960 UTC [1197] LOG:  checkpoint starting: shutdown immediate
....2025-12-07 00:18:13.852 UTC [1197] LOG:  checkpoint complete: wrote 131 buffers (0.8%); 0 WAL file(s) added, 0 removed, 1 recycled; write=0.025 s, sync=0.868 s, total=4.895 s; sync files=13698, longest=0.048 s, average=0.001 s; distance=15386 kB, estimate=15386 kB; lsn=0/2EADB00, redo lsn=0/2EADB00
2025-12-07 00:18:13.937 UTC [1196] LOG:  database system is shut down
 done
server stopped</pre>
