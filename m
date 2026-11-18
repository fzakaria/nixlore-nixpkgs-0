From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plann: init at 1.3.0
Date: Wed, 18 Nov 2026 12:22:53 +0000
Message-ID: <589805.c6978443681@nixpkgs.nixlore.dev>
In-Reply-To: <589805@nixpkgs.nixlore.dev>
References: <589805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589805#issuecomment-6978443681
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#589805](https://github.com/NixOS/nixpkgs/pull/589805)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 589805`
Commit: [`5d31cf77fe82ea66409375556f7fdc04767a0c1d`](https://github.com/NixOS/nixpkgs/commit/5d31cf77fe82ea66409375556f7fdc04767a0c1d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5d31cf77fe82ea66409375556f7fdc04767a0c1d..pull/589805/head))
Merge: [`665687fce96d6f686b19d868d2487ed120fa659e`](https://github.com/NixOS/nixpkgs/commit/665687fce96d6f686b19d868d2487ed120fa659e)

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/44296509893

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- plann
- plann.dist

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- plann
- plann.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- plann
- plann.dist

---

Error logs: `aarch64-darwin`

plann
<pre>                    meta = pop_unraisable()
                except IndexError:
                    break

                if isinstance(meta, BaseException):
                    hook_error = RuntimeError(&quot;Failed to process unraisable exception&quot;)
                    hook_error.__cause__ = meta
                    errors.append(hook_error)
                    continue

                msg = meta.msg
                try:
&gt;                   warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))
E                   pytest.PytestUnraisableExceptionWarning: Exception ignored while calling weakref callback &lt;finalize object at 0x10c85b900; dead&gt;: None

/nix/store/lgwsfls1090kp585sjg98bpy8r9rx1kf-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/unraisableexception.py:67: PytestUnraisableExceptionWarning
=========================== short test summary info ============================
FAILED tests/test_functional.py::test_plann - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_plann_cli.py::test_freebusy_sync_needs_exactly_one_target - pytest.PytestUnraisableExceptionWarning: Exception ignored while calling we...
=================== 2 failed, 182 passed, 1 skipped in 2.97s ===================</pre>
