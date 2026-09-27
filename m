From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fromager: 0.95.0 -> 0.97.0
Date: Sun, 27 Sep 2026 19:01:52 +0000
Message-ID: <567090.c5858812963@nixpkgs.nixlore.dev>
In-Reply-To: <567090@nixpkgs.nixlore.dev>
References: <567090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567090#issuecomment-5858812963
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 567090 --include-pr 567599`
Commit: `b3749ca1e8b5dcf695d992911ad60155b4497694`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fromager

---
### `aarch64-linux`

  :x: 1 package failed to build:

- fromager

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- fromager

---

fromager
<pre>                    str(patches_dir),
                    &quot;minimize&quot;,
                    str(requirements_file),
                    str(graph_file),
                ],
            )

            # Check that command runs successfully
&gt;           assert result.exit_code == 0, f&quot;Command failed with output: {result.output}&quot;
E           AssertionError: Command failed with output:
E           assert 1 == 0
E            +  where 1 = &lt;Result FileExistsError(17, &#x27;File exists&#x27;)&gt;.exit_code

tests/test_minimize.py:125: AssertionError
------------------------------ Captured log call -------------------------------
DEBUG    fromager.packagesettings._settings:_settings.py:133 settings file /build/source/overrides/settings.yaml does not exist, ignoring
DEBUG    fromager.context:context.py:185 creating /build/source/sdists-repo/builds
=========================== short test summary info ============================
FAILED tests/test_minimize.py::test_minimize_command - AssertionError: Command failed with output:
================== 1 failed, 955 passed, 4 skipped in 16.05s ===================</pre>
