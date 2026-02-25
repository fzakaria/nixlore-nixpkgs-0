From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] backblaze-b2: 4.5.1 -> 4.6.0
Date: Wed, 25 Feb 2026 22:28:20 +0000
Message-ID: <494165.c3962501549@nixpkgs.nixlore.dev>
In-Reply-To: <494165@nixpkgs.nixlore.dev>
References: <494165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494165#issuecomment-3962501549
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 494165`
Commit: `a5802872326a0638644a370319de86cf6a8208b6`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-component-tests.backblaze_b2

  :white_check_mark: 15 packages built:

- backblaze-b2
- backblaze-b2.dist
- deja-dup
- duplicity
- duplicity.dist
- duply
- nixpkgs-manual
- python313Packages.b2sdk
- python313Packages.b2sdk.dist
- python313Packages.rst2ansi
- python313Packages.rst2ansi.dist
- python314Packages.b2sdk
- python314Packages.b2sdk.dist
- python314Packages.rst2ansi
- python314Packages.rst2ansi.dist

---

Error logs: `x86_64-linux`

tests.home-assistant-component-tests.backblaze_b2
<pre>  File &quot;/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/python3.13/unittest/mock.py&quot;, line 1173, in _mock_call
    return self._execute_mock_call(*args, **kwargs)
           ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/python3.13/unittest/mock.py&quot;, line 1228, in _execute_mock_call
    raise effect
  File &quot;/build/source/homeassistant/components/backblaze_b2/repairs.py&quot;, line 74, in async_check_for_repair_issues
    await hass.async_add_executor_job(bucket.api.account_info.get_allowed)
          ~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/python3.13/unittest/mock.py&quot;, line 1169, in __call__
    return self._mock_call(*args, **kwargs)
           ~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/python3.13/unittest/mock.py&quot;, line 1173, in _mock_call
    return self._execute_mock_call(*args, **kwargs)
           ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/python3.13/unittest/mock.py&quot;, line 1228, in _execute_mock_call
    raise effect
b2sdk._internal.exception.Unauthorized: test (auth_failed)
=========================== short test summary info ============================
ERROR tests/components/backblaze_b2/test_repairs.py::test_repair_issue_creation[exception0-0] - b2sdk._internal.exception.Unauthorized: test (auth_failed)
========================= 73 passed, 1 error in 3.54s ==========================</pre>
