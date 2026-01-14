From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libpqxx: enable tests, enable structuredAttrs
Date: Wed, 14 Jan 2026 17:58:20 +0000
Message-ID: <476936.c3750888730@nixpkgs.nixlore.dev>
In-Reply-To: <476936@nixpkgs.nixlore.dev>
References: <476936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476936#issuecomment-3750888730
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 476936`
Commit: `e22ded9d9fb3c44c3577a6a90cb80f5c608f75fb`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- hydra
- hydra.doc

  :white_check_mark: 2 packages built:

- libpqxx
- libpqxx.dev

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- hydra
- hydra.doc

  :white_check_mark: 2 packages built:

- libpqxx
- libpqxx.dev

---

Error logs: `x86_64-linux`

hydra
<pre>[2/2] 🌖 testsuite                   44s
[2/2] 🌗 testsuite                   45s
[2/2] 🌘 testsuite                   46s
[2/2] 🌑 testsuite                   47s
[2/2] 🌒 testsuite                   48s
[2/2] 🌓 testsuite                   49s
[2/2] 🌔 testsuite                   50s
[2/2] 🌕 testsuite                   51s
[2/2] 🌖 testsuite                   52s
[2/2] 🌗 testsuite                   53s
2/2 testsuite         OK             53.24s

Summary of Failures:

1/2 perlcritic FAIL            9.33s   exit status 2

Ok:                1
Fail:              1

Full log written to /build/source/build/meson-logs/testlog.txt</pre>

---

Error logs: `aarch64-linux`

hydra
<pre>src/lib/Hydra/Plugin/GithubPulls.pm: split() called with a quoted pattern at line 34, column 17.  The first argument to split() is a regex pattern, not a string (other than the space character special case). Use slashes to quote the pattern argument.  (Severity: 1)
src/lib/Hydra/Plugin/GithubPulls.pm: split() called with a quoted pattern at line 37, column 27.  The first argument to split() is a regex pattern, not a string (other than the space character special case). Use slashes to quote the pattern argument.  (Severity: 1)
src/lib/Hydra/Plugin/RunCommand.pm: split() called with a quoted pattern at line 88, column 17.  The first argument to split() is a regex pattern, not a string (other than the space character special case). Use slashes to quote the pattern argument.  (Severity: 1)
src/lib/Hydra/Controller/User.pm: split() called with a quoted pattern at line 109, column 23.  The first argument to split() is a regex pattern, not a string (other than the space character special case). Use slashes to quote the pattern argument.  (Severity: 1)
src/lib/Hydra/Controller/User.pm: split() called with a quoted pattern at line 113, column 40.  The first argument to split() is a regex pattern, not a string (other than the space character special case). Use slashes to quote the pattern argument.  (Severity: 1)
t/queue-runner/notifications.t: split() called with a quoted pattern at line 112, column 44.  The first argument to split() is a regex pattern, not a string (other than the space character special case). Use slashes to quote the pattern argument.  (Severity: 1)
stderr:
Executing perlcritic against /build/source

2/2 testsuite         OK             43.14s

Summary of Failures:

1/2 perlcritic FAIL           10.10s   exit status 2

Ok:                1
Fail:              1

Full log written to /build/source/build/meson-logs/testlog.txt</pre>

----

Seems like `hydra` is already broken on master.
