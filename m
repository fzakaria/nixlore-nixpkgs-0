From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiohomeconnect: 0.41.0 -> 0.42.0
Date: Sat, 07 Nov 2026 19:20:41 +0000
Message-ID: <584590.c6711900839@nixpkgs.nixlore.dev>
In-Reply-To: <584590@nixpkgs.nixlore.dev>
References: <584590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584590#issuecomment-6711900839
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 584590`
Commit: `3a8007f114cbc643bd0d66ca4a8801e485b872b7`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- tests.home-assistant-components.home_connect

  ✅ 2 packages built:

- python314Packages.aiohomeconnect
- python313Packages.aiohomeconnect

---

tests.home-assistant-components.home_connect
<pre>../../nix/store/4szz4ccm6si1zdxha637xq4d56gf2w9i-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/python.py:124
  /nix/store/4szz4ccm6si1zdxha637xq4d56gf2w9i-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/python.py:124: PytestRemovedIn10Warning: Passing a non-Collection iterable to parametrize is deprecated.
  Test: tests/components/home_connect/test_services.py::test_set_program_and_options, argvalues type: zip
  Please convert to a list or tuple.
  See https://docs.pytest.org/en/stable/deprecations.html#parametrize-iterators
    metafunc.parametrize(*marker.args, **marker.kwargs, _param_mark=marker)

../../nix/store/4szz4ccm6si1zdxha637xq4d56gf2w9i-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/python.py:124
  /nix/store/4szz4ccm6si1zdxha637xq4d56gf2w9i-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/python.py:124: PytestRemovedIn10Warning: Passing a non-Collection iterable to parametrize is deprecated.
  Test: tests/components/home_connect/test_services.py::test_set_program_and_options_exceptions, argvalues type: zip
  Please convert to a list or tuple.
  See https://docs.pytest.org/en/stable/deprecations.html#parametrize-iterators
    metafunc.parametrize(*marker.args, **marker.kwargs, _param_mark=marker)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
1 snapshot failed. 255 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/home_connect/test_diagnostics.py::test_async_get_config_entry_diagnostics - AssertionError: assert [+ received] == [- snapshot]
================== 1 failed, 389 passed, 2 warnings in 52.27s ==================</pre>
