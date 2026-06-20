From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] terminal-notifier: replace binary fetch with build
Date: Sat, 20 Jun 2026 02:45:58 +0000
Message-ID: <529756.c4756102512@nixpkgs.nixlore.dev>
In-Reply-To: <529756@nixpkgs.nixlore.dev>
References: <529756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529756#issuecomment-4756102512
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 529756`
Commit: `c192e48eb8df0d65af7cc4667dcc0e020e0097b0`

---
### `aarch64-darwin`

  :x: 3 packages failed to build:

- borgmatic
- moonraker
- prometheus-borgmatic-exporter

  :white_check_mark: 13 packages built:

- apprise (python313Packages.apprise)
- changedetection-io
- healthchecks
- mealie
- nemorosa
- pinchflat
- prefect (python313Packages.prefect)
- python313Packages.pync
- python314Packages.apprise
- python314Packages.pync
- shelfmark
- terminal-notifier
- unifi-protect-backup

---

borgmatic
<pre>message = &#x27;handle() expected to be called at least 3 times, called 1 time&#x27;

    def __raise(self, exception: type[BaseException], message: str) -&gt; NoReturn:
        &quot;&quot;&quot;Safe internal raise implementation.

        In case we&#x27;re patching builtins, it&#x27;s important to reset the
        expectation before raising any exceptions or else things like
        open() might be stubbed out and the resulting runner errors are very
        difficult to diagnose.
        &quot;&quot;&quot;
        self._reset()
&gt;       raise exception(message)
E       flexmock.exceptions.MethodCallError: handle() expected to be called at least 3 times, called 1 time

/nix/store/jxmnmrkcykryhjbzbj4vy7nzpra5lgwk-python3.13-flexmock-0.13.0/lib/python3.13/site-packages/flexmock/_api.py:763: MethodCallError
------------------------------ Captured log call -------------------------------
INFO     None::0 Traceback (most recent call last):
=========================== short test summary info ============================
FAILED tests/integration/test_execute.py::test_log_outputs_logs_multiline_error_output - flexmock.exceptions.MethodCallError: handle() expected to be called at leas...
================ 1 failed, 2606 passed, 2 deselected in 26.60s =================</pre>
