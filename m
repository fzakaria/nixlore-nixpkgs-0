From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.disposable-email-domains: 0.0.193 -> 0.0.201
Date: Fri, 12 Jun 2026 15:06:33 +0000
Message-ID: <531020.c4692502728@nixpkgs.nixlore.dev>
In-Reply-To: <531020@nixpkgs.nixlore.dev>
References: <531020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531020#issuecomment-4692502728
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 531020`
Commit: `659f26db42e3042ad2b63fed9a6a8f45318638a5`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- weblate

  :white_check_mark: 2 packages built:

- python313Packages.disposable-email-domains
- python314Packages.disposable-email-domains

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.disposable-email-domains
- python314Packages.disposable-email-domains
- weblate

---
### `x86_64-darwin`

  :white_check_mark: 2 packages built:

- python313Packages.disposable-email-domains
- python314Packages.disposable-email-domains

---
### `aarch64-darwin`

  :white_check_mark: 2 packages built:

- python313Packages.disposable-email-domains
- python314Packages.disposable-email-domains

---

weblate
<pre>ERROR weblate/trans/tests/test_widgets.py::WidgetsLanguageRenderTest::test_language_badge - django.db.utils.OperationalError: out of shared memory
ERROR weblate/trans/tests/test_widgets.py::WidgetsLanguageRenderTest::test_multi_auto - django.db.utils.OperationalError: out of shared memory
ERROR weblate/trans/tests/test_widgets.py::WidgetsLanguageRenderTest::test_multi_blue - django.db.utils.OperationalError: out of shared memory
ERROR weblate/trans/tests/test_widgets.py::WidgetsLanguageRenderTest::test_multi_green - django.db.utils.OperationalError: out of shared memory
ERROR weblate/trans/tests/test_widgets.py::WidgetsLanguageRenderTest::test_multi_red - django.db.utils.OperationalError: out of shared memory
ERROR weblate/trans/tests/test_widgets.py::WidgetsLanguageRenderTest::test_open_graph - django.db.utils.OperationalError: out of shared memory
ERROR weblate/trans/tests/test_widgets.py::WidgetsLanguageRenderTest::test_status_badge - django.db.utils.OperationalError: out of shared memory
ERROR weblate/trans/tests/test_widgets.py::WidgetsLanguageRenderTest::test_svg_badge - django.db.utils.OperationalError: out of shared memory
= 331 failed, 6431 passed, 662 skipped, 25 warnings, 52 errors in 259.26s (0:04:19) =
stopping postgresql
waiting for server to shut down....2026-06-12 13:25:52.654 UTC [4285] LOG:  received fast shutdown request
2026-06-12 13:25:52.655 UTC [4285] LOG:  aborting any active transactions
2026-06-12 13:25:52.656 UTC [4285] LOG:  background worker &quot;logical replication launcher&quot; (PID 4291) exited with exit code 1
2026-06-12 13:25:52.918 UTC [4286] LOG:  checkpoint complete: wrote 827 buffers (5.0%); 0 WAL file(s) added, 0 removed, 33 recycled; write=169.234 s, sync=0.049 s, total=169.504 s; sync files=13566, longest=0.001 s, average=0.001 s; distance=540619 kB, estimate=540619 kB; lsn=0/4679E408, redo lsn=0/4300AB50
2026-06-12 13:25:52.919 UTC [4286] LOG:  shutting down
2026-06-12 13:25:52.919 UTC [4286] LOG:  checkpoint starting: shutdown immediate
2026-06-12 13:25:53.183 UTC [4286] LOG:  checkpoint complete: wrote 3301 buffers (20.1%); 0 WAL file(s) added, 0 removed, 3 recycled; write=0.020 s, sync=0.243 s, total=0.264 s; sync files=1163, longest=0.001 s, average=0.001 s; distance=56910 kB, estimate=492248 kB; lsn=0/4679E480, redo lsn=0/4679E480
2026-06-12 13:25:53.207 UTC [4285] LOG:  database system is shut down
 done
server stopped</pre>
