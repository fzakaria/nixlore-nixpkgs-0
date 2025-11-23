From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.eyed3: 0.9.8 -> 0.9.9
Date: Sun, 23 Nov 2025 14:29:31 +0000
Message-ID: <462426.c3568016902@nixpkgs.nixlore.dev>
In-Reply-To: <462426@nixpkgs.nixlore.dev>
References: <462426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462426#issuecomment-3568016902
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 462426`
Commit: [`873fe25eff14fb2f7885bcacf231fd5e405d7959`](https://github.com/NixOS/nixpkgs/commit/873fe25eff14fb2f7885bcacf231fd5e405d7959) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/873fe25eff14fb2f7885bcacf231fd5e405d7959..pull/462426/head))
Merge: [`f4ce2ce5a1bd09354e00caf6e6f4ef0c010a03be`](https://github.com/NixOS/nixpkgs/commit/f4ce2ce5a1bd09354e00caf6e6f4ef0c010a03be)

Logs: https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/19612453688

---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- abcde
- caesura
- eartag
- eyed3 (python313Packages.eyed3)
- eyed3.dist (python313Packages.eyed3.dist)
- gpodder
- music-assistant
- music-assistant.dist
- python312Packages.eyed3
- python312Packages.eyed3.dist

---
### `aarch64-linux`

  :white_check_mark: 10 packages built:

- abcde
- caesura
- eartag
- eyed3 (python313Packages.eyed3)
- eyed3.dist (python313Packages.eyed3.dist)
- gpodder
- music-assistant
- music-assistant.dist
- python312Packages.eyed3
- python312Packages.eyed3.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- gpodder

  :white_check_mark: 8 packages built:

- caesura
- eartag
- eyed3 (python313Packages.eyed3)
- eyed3.dist (python313Packages.eyed3.dist)
- music-assistant
- music-assistant.dist
- python312Packages.eyed3
- python312Packages.eyed3.dist

---

Error logs: `x86_64-darwin`

gpodder
<pre>
                    if sys.platform == &quot;darwin&quot; and port == 5000:
                        print(
                            &quot;On macOS, try disabling the &#x27;AirPlay Receiver&#x27; service&quot;
                            &quot; from System Preferences -&gt; General -&gt; AirDrop &amp; Handoff.&quot;,
                            file=sys.stderr,
                        )

&gt;               sys.exit(1)
E               SystemExit: 1

/nix/store/j7ixcjjpjdgm7cg2v7443w74m8839i22-python3.13-werkzeug-3.1.3/lib/python3.13/site-packages/werkzeug/serving.py:782: SystemExit
---------------------------- Captured stderr setup -----------------------------
Operation not permitted
=========================== short test summary info ============================
ERROR tests/test_feedcore.py::test_easy - SystemExit: 1
ERROR tests/test_feedcore.py::test_redirect - SystemExit: 1
ERROR tests/test_feedcore.py::test_redirect_loop - SystemExit: 1
ERROR tests/test_feedcore.py::test_temporary_error_retry - SystemExit: 1
============================== 4 errors in 3.18s ===============================</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- gpodder

  :white_check_mark: 8 packages built:

- caesura
- eartag
- eyed3 (python313Packages.eyed3)
- eyed3.dist (python313Packages.eyed3.dist)
- music-assistant
- music-assistant.dist
- python312Packages.eyed3
- python312Packages.eyed3.dist
