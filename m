From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.zxcvbn: migrate to pyproject
Date: Sat, 13 Jun 2026 14:12:32 +0000
Message-ID: <531371.c4698760165@nixpkgs.nixlore.dev>
In-Reply-To: <531371@nixpkgs.nixlore.dev>
References: <531371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531371#issuecomment-4698760165
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 531371`
Commit: [`787d6a89b8a8f262dc47531b2284cbc467dc9bbe`](https://github.com/NixOS/nixpkgs/commit/787d6a89b8a8f262dc47531b2284cbc467dc9bbe) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/787d6a89b8a8f262dc47531b2284cbc467dc9bbe..pull/531371/head))
Merge: [`f733e8f777f0e038f8eb7e575857affffdad37f9`](https://github.com/NixOS/nixpkgs/commit/f733e8f777f0e038f8eb7e575857affffdad37f9)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/27468022844

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- irrd
- irrd.dist

  :white_check_mark: 26 packages built:

- authentik
- flexget
- flexget.dist
- passExtensions.pass-audit
- passExtensions.pass-audit.dist
- passExtensions.pass-audit.man
- passExtensions.pass-import
- passExtensions.pass-import.dist
- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist
- powerdns-admin
- pretalx
- pretalx.dist
- pretalx.static
- pwdsphinx
- pwdsphinx.dist
- python313Packages.flask-security
- python313Packages.flask-security.dist
- python313Packages.zxcvbn
- python313Packages.zxcvbn.dist
- python314Packages.flask-security
- python314Packages.flask-security.dist
- python314Packages.zxcvbn
- python314Packages.zxcvbn.dist

---

Error logs: `x86_64-linux`

irrd
<pre>    warnings.warn(&quot;Support for RESP2 will be removed in version 6.x&quot;, DeprecationWarning)

irrd/storage/tests/test_database.py::TestDatabaseHandlerLive::test_rpki_status_storage
  /build/source/irrd/storage/tests/test_database.py:841: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
    dh.delete_journal_entries_before_date(datetime.utcnow(), &quot;TEST&quot;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED irrd/mirroring/tests/test_scheduler.py::TestMirrorScheduler::test_scheduler_runs_rpsl_import - AssertionError: assert 1 == 0
=========== 1 failed, 775 passed, 213 warnings in 115.84s (0:01:55) ============
stopping postgresql
waiting for server to shut down....2026-06-13 13:39:57.671 UTC [1202] LOG:  received fast shutdown request
2026-06-13 13:39:57.672 UTC [1202] LOG:  aborting any active transactions
2026-06-13 13:39:57.677 UTC [1202] LOG:  background worker &quot;logical replication launcher&quot; (PID 1208) exited with exit code 1
2026-06-13 13:39:57.679 UTC [1203] LOG:  shutting down
2026-06-13 13:39:57.680 UTC [1203] LOG:  checkpoint starting: shutdown immediate
...2026-06-13 13:40:01.347 UTC [1203] LOG:  checkpoint complete: wrote 343 buffers (2.1%); 0 WAL file(s) added, 0 removed, 1 recycled; write=0.025 s, sync=2.334 s, total=3.668 s; sync files=22570, longest=0.517 s, average=0.001 s; distance=21771 kB, estimate=21771 kB; lsn=0/2E58378, redo lsn=0/2E58378
2026-06-13 13:40:01.356 UTC [1202] LOG:  database system is shut down
 done
server stopped</pre>

---
### `aarch64-linux`

  :white_check_mark: 28 packages built:

- authentik
- flexget
- flexget.dist
- irrd
- irrd.dist
- passExtensions.pass-audit
- passExtensions.pass-audit.dist
- passExtensions.pass-audit.man
- passExtensions.pass-import
- passExtensions.pass-import.dist
- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist
- powerdns-admin
- pretalx
- pretalx.dist
- pretalx.static
- pwdsphinx
- pwdsphinx.dist
- python313Packages.flask-security
- python313Packages.flask-security.dist
- python313Packages.zxcvbn
- python313Packages.zxcvbn.dist
- python314Packages.flask-security
- python314Packages.flask-security.dist
- python314Packages.zxcvbn
- python314Packages.zxcvbn.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- passExtensions.pass-import
- passExtensions.pass-import.dist

  :white_check_mark: 18 packages built:

- flexget
- flexget.dist
- passExtensions.pass-audit
- passExtensions.pass-audit.dist
- passExtensions.pass-audit.man
- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist
- powerdns-admin
- python313Packages.flask-security
- python313Packages.flask-security.dist
- python313Packages.zxcvbn
- python313Packages.zxcvbn.dist
- python314Packages.flask-security
- python314Packages.flask-security.dist
- python314Packages.zxcvbn
- python314Packages.zxcvbn.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- passExtensions.pass-import
- passExtensions.pass-import.dist
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist

  :white_check_mark: 16 packages built:

- flexget
- flexget.dist
- passExtensions.pass-audit
- passExtensions.pass-audit.dist
- passExtensions.pass-audit.man
- pgadmin4
- pgadmin4.dist
- powerdns-admin
- python313Packages.flask-security
- python313Packages.flask-security.dist
- python313Packages.zxcvbn
- python313Packages.zxcvbn.dist
- python314Packages.flask-security
- python314Packages.flask-security.dist
- python314Packages.zxcvbn
- python314Packages.zxcvbn.dist

---

Error logs: `aarch64-darwin`

pgadmin4-desktopmode
<pre>➤ YN0000: │ /nix/build/nix-4284-2848837567/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: README.md
➤ YN0000: │ /nix/build/nix-4284-2848837567/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: lib/bundle.js
➤ YN0000: │ /nix/build/nix-4284-2848837567/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: lib/bundle.js.map
➤ YN0000: │ /nix/build/nix-4284-2848837567/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: lib/index.d.ts
➤ YN0000: │ /nix/build/nix-4284-2848837567/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: lib/index.js
➤ YN0000: │ /nix/build/nix-4284-2848837567/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: lib/index.js.map
➤ YN0000: │ /nix/build/nix-4284-2848837567/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: lib/styles.css
➤ YN0000: │ /nix/build/nix-4284-2848837567/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: lib/styles.css.map
➤ YN0000: │ /nix/build/nix-4284-2848837567/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: package.json
➤ YN0000: │ /nix/build/nix-4284-2848837567/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: Package archive generated in /nix/build/nix-4284-2848837567/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4/package.tgz
➤ YN0000: │ /nix/build/nix-4284-2848837567/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: Done in 0s 77ms
(node:11523) Warning: File descriptor 19 closed but not opened in unmanaged mode
(Use `node --trace-warnings ...` to show where the warning was created)
➤ YN0000: └ Completed in 8s 194ms
➤ YN0000: ┌ Link step
➤ 8;;https://yarnpkg.com/advanced/error-codes#yn0001---exceptionYN00018;;: │ AggregateError: While persisting /nix/build/nix-4284-2848837567/source/web/.yarn/cache/browserify-npm-17.0.1-dca4a98f1b-d55cb02562.zip/node_modules/browserify/ -&gt; /nix/build/nix-4284-2848837567/source/web/node_modules/browserify EBADF: bad file descriptor, write
    at node:fs:2293:20
    at FSReqCallback.oncomplete (node:fs:185:23)
➤ YN0000: └ Completed in 4s 825ms
➤ YN0000: · Failed with errors in 13s 233ms</pre>
