From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hypothesis-jsonschema: init at 0.23.1
Date: Thu, 12 Feb 2026 09:16:02 +0000
Message-ID: <478136.c3889680234@nixpkgs.nixlore.dev>
In-Reply-To: <478136@nixpkgs.nixlore.dev>
References: <478136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478136#issuecomment-3889680234
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 478136`
Commit: `02a7d4e780afe91eb7d417c5feb95a9c6ce4e93c`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.hypothesis-jsonschema
- python313Packages.hypothesis-jsonschema.dist
- python314Packages.hypothesis-jsonschema
- python314Packages.hypothesis-jsonschema.dist

---

Error logs: `x86_64-linux`

python313Packages.hypothesis-jsonschema
<pre>                                  ^^^^^^^^^^^^^^

tests/test_version.py:34:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

    @lru_cache
    def get_releases():
        pattern = re.compile(r&quot;^#### (\d+\.\d+\.\d+) - (\d\d\d\d-\d\d-\d\d)$&quot;)
&gt;       with open(Path(__file__).parent.parent / &quot;CHANGELOG.md&quot;) as f:
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       FileNotFoundError: [Errno 2] No such file or directory: &#x27;/build/hypothesis-jsonschema-0.23.1/CHANGELOG.md&#x27;

tests/test_version.py:25: FileNotFoundError
=========================== short test summary info ============================
FAILED tests/test_version.py::test_version_increments_are_correct - FileNotFoundError: [Errno 2] No such file or directory: &#x27;/build/hypothesis-jsonschema-0.23.1/CHANGELOG.md&#x27;
FAILED tests/test_version.py::test_changelog_is_ordered - FileNotFoundError: [Errno 2] No such file or directory: &#x27;/build/hypothesis-jsonschema-0.23.1/CHANGELOG.md&#x27;
FAILED tests/test_version.py::test_last_release_against_changelog - FileNotFoundError: [Errno 2] No such file or directory: &#x27;/build/hypothesis-jsonschema-0.23.1/CHANGELOG.md&#x27;
ERROR tests/test_canonicalise.py
ERROR tests/test_from_schema.py
==================== 3 failed, 1 passed, 2 errors in 6.24s =====================</pre>

python314Packages.hypothesis-jsonschema
<pre>                                  ^^^^^^^^^^^^^^

tests/test_version.py:34:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

    @lru_cache
    def get_releases():
        pattern = re.compile(r&quot;^#### (\d+\.\d+\.\d+) - (\d\d\d\d-\d\d-\d\d)$&quot;)
&gt;       with open(Path(__file__).parent.parent / &quot;CHANGELOG.md&quot;) as f:
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       FileNotFoundError: [Errno 2] No such file or directory: &#x27;/build/hypothesis-jsonschema-0.23.1/CHANGELOG.md&#x27;

tests/test_version.py:25: FileNotFoundError
=========================== short test summary info ============================
FAILED tests/test_version.py::test_changelog_is_ordered - FileNotFoundError: [Errno 2] No such file or directory: &#x27;/build/hypothesis-jsonschema-0.23.1/CHANGELOG.md&#x27;
FAILED tests/test_version.py::test_version_increments_are_correct - FileNotFoundError: [Errno 2] No such file or directory: &#x27;/build/hypothesis-jsonschema-0.23.1/CHANGELOG.md&#x27;
FAILED tests/test_version.py::test_last_release_against_changelog - FileNotFoundError: [Errno 2] No such file or directory: &#x27;/build/hypothesis-jsonschema-0.23.1/CHANGELOG.md&#x27;
ERROR tests/test_canonicalise.py
ERROR tests/test_from_schema.py
==================== 3 failed, 1 passed, 2 errors in 6.79s =====================</pre>
