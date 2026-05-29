From: "Bad3r" <Bad3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.markitdown: 0.1.4 -> 0.1.6, fix passthru.updateScript
Date: Fri, 29 May 2026 17:49:19 +0000
Message-ID: <525661.c4578148410@nixpkgs.nixlore.dev>
In-Reply-To: <525661@nixpkgs.nixlore.dev>
References: <525661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525661#issuecomment-4578148410
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 525661`
Commit: [`87a1c060784dc04b243ac6bfdacc291f08d2095b`](https://github.com/NixOS/nixpkgs/commit/87a1c060784dc04b243ac6bfdacc291f08d2095b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/87a1c060784dc04b243ac6bfdacc291f08d2095b..pull/525661/head))
Merge: [`814ab957d426b1d6668319c387b8ebe9bb63192c`](https://github.com/NixOS/nixpkgs/commit/814ab957d426b1d6668319c387b8ebe9bb63192c)

Logs: https://github.com/Bad3r/nixpkgs-review-gha/actions/runs/26652781256

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- alpaca
- convertx
- markitdown-mcp
- python313Packages.markitdown
- python314Packages.markitdown

---

python313Packages.markitdown
<pre>        # Create CU client
        self._client = ContentUnderstandingClient(
            endpoint=endpoint,
            credential=credential,
&gt;           user_agent_policy=UserAgentPolicy(user_agent=user_agent),
                              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
        )
E       TypeError: UserAgentPolicy() takes no arguments

/nix/store/3wqby6gm7s437ngv1y8hvq2j38famp7v-python3.13-markitdown-0.1.6/lib/python3.13/site-packages/markitdown/converters/_cu_converter.py:507: TypeError
=============================== warnings summary ===============================
../../../../nix/store/5j4ga361rvyk3i09h3cbhmj5xfga23jm-python3.13-pydub-0.25.1/lib/python3.13/site-packages/pydub/utils.py:170
  /nix/store/5j4ga361rvyk3i09h3cbhmj5xfga23jm-python3.13-pydub-0.25.1/lib/python3.13/site-packages/pydub/utils.py:170: RuntimeWarning: Couldn&#x27;t find ffmpeg or avconv - defaulting to ffmpeg, but may not work
    warn(&quot;Couldn&#x27;t find ffmpeg or avconv - defaulting to ffmpeg, but may not work&quot;, RuntimeWarning)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_cu_converter.py::TestGetAnalyzerError::test_nonexistent_analyzer_raises_value_error - TypeError: UserAgentPolicy() takes no arguments
FAILED tests/test_cu_converter.py::TestRegistrationPriority::test_cu_registered_before_docintel - TypeError: UserAgentPolicy() takes no arguments
===== 2 failed, 159 passed, 2 skipped, 173 deselected, 1 warning in 17.39s =====</pre>

python314Packages.markitdown
<pre>        # Create CU client
        self._client = ContentUnderstandingClient(
            endpoint=endpoint,
            credential=credential,
&gt;           user_agent_policy=UserAgentPolicy(user_agent=user_agent),
                              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
        )
E       TypeError: UserAgentPolicy() takes no arguments

/nix/store/glrww6k6s4389bzr905hvwzp282gpga6-python3.14-markitdown-0.1.6/lib/python3.14/site-packages/markitdown/converters/_cu_converter.py:507: TypeError
=============================== warnings summary ===============================
../../../../nix/store/6d3djfiwhcv2v5i0dggb70lybqy2ys5q-python3.14-pydub-0.25.1/lib/python3.14/site-packages/pydub/utils.py:170
  /nix/store/6d3djfiwhcv2v5i0dggb70lybqy2ys5q-python3.14-pydub-0.25.1/lib/python3.14/site-packages/pydub/utils.py:170: RuntimeWarning: Couldn&#x27;t find ffmpeg or avconv - defaulting to ffmpeg, but may not work
    warn(&quot;Couldn&#x27;t find ffmpeg or avconv - defaulting to ffmpeg, but may not work&quot;, RuntimeWarning)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_cu_converter.py::TestGetAnalyzerError::test_nonexistent_analyzer_raises_value_error - TypeError: UserAgentPolicy() takes no arguments
FAILED tests/test_cu_converter.py::TestRegistrationPriority::test_cu_registered_before_docintel - TypeError: UserAgentPolicy() takes no arguments
===== 2 failed, 159 passed, 2 skipped, 173 deselected, 1 warning in 17.69s =====</pre>

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- alpaca
- convertx
- markitdown-mcp
- python313Packages.markitdown
- python314Packages.markitdown

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- markitdown-mcp
- python313Packages.markitdown
- python314Packages.markitdown

---

python313Packages.markitdown
<pre>        # Create CU client
        self._client = ContentUnderstandingClient(
            endpoint=endpoint,
            credential=credential,
&gt;           user_agent_policy=UserAgentPolicy(user_agent=user_agent),
                              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
        )
E       TypeError: UserAgentPolicy() takes no arguments

/nix/store/696aqkzk1qck0sfpd8bd2q5ibvnspzm1-python3.13-markitdown-0.1.6/lib/python3.13/site-packages/markitdown/converters/_cu_converter.py:507: TypeError
=============================== warnings summary ===============================
../../../../../store/4cqdaqj8ijpb4ia1ils65g7zyhbbn828-python3.13-pydub-0.25.1/lib/python3.13/site-packages/pydub/utils.py:170
  /nix/store/4cqdaqj8ijpb4ia1ils65g7zyhbbn828-python3.13-pydub-0.25.1/lib/python3.13/site-packages/pydub/utils.py:170: RuntimeWarning: Couldn&#x27;t find ffmpeg or avconv - defaulting to ffmpeg, but may not work
    warn(&quot;Couldn&#x27;t find ffmpeg or avconv - defaulting to ffmpeg, but may not work&quot;, RuntimeWarning)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_cu_converter.py::TestGetAnalyzerError::test_nonexistent_analyzer_raises_value_error - TypeError: UserAgentPolicy() takes no arguments
FAILED tests/test_cu_converter.py::TestRegistrationPriority::test_cu_registered_before_docintel - TypeError: UserAgentPolicy() takes no arguments
===== 2 failed, 159 passed, 2 skipped, 173 deselected, 1 warning in 10.84s =====</pre>

python314Packages.markitdown
<pre>        # Create CU client
        self._client = ContentUnderstandingClient(
            endpoint=endpoint,
            credential=credential,
&gt;           user_agent_policy=UserAgentPolicy(user_agent=user_agent),
                              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
        )
E       TypeError: UserAgentPolicy() takes no arguments

/nix/store/6f8m0xv7p2h7567sriwzzavf3m3smdz9-python3.14-markitdown-0.1.6/lib/python3.14/site-packages/markitdown/converters/_cu_converter.py:507: TypeError
=============================== warnings summary ===============================
../../../../../store/48ijcdgm4r4fp7162lb49jlzp9apk93r-python3.14-pydub-0.25.1/lib/python3.14/site-packages/pydub/utils.py:170
  /nix/store/48ijcdgm4r4fp7162lb49jlzp9apk93r-python3.14-pydub-0.25.1/lib/python3.14/site-packages/pydub/utils.py:170: RuntimeWarning: Couldn&#x27;t find ffmpeg or avconv - defaulting to ffmpeg, but may not work
    warn(&quot;Couldn&#x27;t find ffmpeg or avconv - defaulting to ffmpeg, but may not work&quot;, RuntimeWarning)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_cu_converter.py::TestGetAnalyzerError::test_nonexistent_analyzer_raises_value_error - TypeError: UserAgentPolicy() takes no arguments
FAILED tests/test_cu_converter.py::TestRegistrationPriority::test_cu_registered_before_docintel - TypeError: UserAgentPolicy() takes no arguments
===== 2 failed, 159 passed, 2 skipped, 173 deselected, 1 warning in 10.62s =====</pre>
