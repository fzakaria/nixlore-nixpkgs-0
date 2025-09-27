From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python313Packages.ariadne: relax graphql-core
Date: Sat, 27 Sep 2025 08:27:57 +0000
Message-ID: <446574.c3341399381@nixpkgs.nixlore.dev>
In-Reply-To: <446574@nixpkgs.nixlore.dev>
References: <446574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446574#issuecomment-3341399381
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 446574`
Commit: `f5dbee708d57170d704721cdb1ec35739902edc8`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- irrd
- irrd.dist

  :white_check_mark: 4 packages built:

- python312Packages.ariadne
- python312Packages.ariadne.dist
- python313Packages.ariadne
- python313Packages.ariadne.dist

---

Error logs: `x86_64-linux`

irrd
<pre>
irrd/mirroring/nrtm4/nrtm4_types.py:8
  /build/source/irrd/mirroring/nrtm4/nrtm4_types.py:8: DeprecationWarning: Please import from joserfc.jwk module, as this module will be removed in version 1.4.0.
    from joserfc.rfc7518.ec_key import ECKey

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR irrd/server/whois/tests/test_query_response.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
========================= 2 warnings, 1 error in 1.51s =========================
stopping postgresql
waiting for server to shut down....2025-09-27 08:23:14.357 UTC [1196] LOG:  received fast shutdown request
2025-09-27 08:23:14.367 UTC [1196] LOG:  aborting any active transactions
2025-09-27 08:23:14.368 UTC [1196] LOG:  background worker &quot;logical replication launcher&quot; (PID 1202) exited with exit code 1
2025-09-27 08:23:14.368 UTC [1197] LOG:  shutting down
2025-09-27 08:23:14.369 UTC [1197] LOG:  checkpoint starting: shutdown immediate
2025-09-27 08:23:14.376 UTC [1197] LOG:  checkpoint complete: wrote 4 buffers (0.0%); 0 WAL file(s) added, 0 removed, 0 recycled; write=0.002 s, sync=0.002 s, total=0.008 s; sync files=4, longest=0.001 s, average=0.001 s; distance=0 kB, estimate=0 kB; lsn=0/19157F8, redo lsn=0/19157F8
2025-09-27 08:23:14.380 UTC [1196] LOG:  database system is shut down
 done
server stopped</pre>
