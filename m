From: "mhdask" <mhdask@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ariadne-codegen: init at 0.19.0
Date: Fri, 25 Sep 2026 20:31:05 +0000
Message-ID: <558052.c5839149447@nixpkgs.nixlore.dev>
In-Reply-To: <558052@nixpkgs.nixlore.dev>
References: <558052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558052#issuecomment-5839149447
X-GitHub-Login: mhdask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> please run https://github.com/mirumee/ariadne-codegen/tree/main/tests using pytestCheckHook

They are run by default, unless excluded by disabledTests

============================= test session starts ==============================
platform linux -- Python 3.14.7, pytest-9.1.1, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
testpaths: tests
plugins: mock-3.15.1, asyncio-1.4.0, anyio-4.14.2
asyncio: mode=Mode.AUTO, debug=False, asyncio_default_fixture_loop_scope=None, asyncio_default_test_loop_scope=function
collected 36 items

tests/test_extension_sentry.py .                                         [  2%]
tests/test_log_filter.py .....                                           [ 16%]
tests/test_middleware.py ..............................                  [100%]

=============================== warnings summary ===============================
tests/test_middleware.py:8
  /build/source/tests/test_middleware.py:8: StarletteDeprecationWarning: Using `httpx` with `starlette.testclient` is deprecated; install `httpx2` instead.
    from starlette.testclient import TestClient

tests/test_middleware.py::test_is_valid_uuid4
  tests/test_middleware.py:176: PytestWarning: The test <Function test_is_valid_uuid4> is marked with '@pytest.mark.asyncio' but it is not an async function. Please remove the asyncio mark. If the test is not marked explicitly, check for global marks applied via 'pytestmark'.
    def test_is_valid_uuid4():

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
======================== 36 passed, 2 warnings in 0.29s ========================
Finished executing pytestCheckPhase
Running phase: pytestcachePhase
Running phase: pytestRemoveBytecodePhase
/nix/store/qzd3n7nr0mf78r39nr3wc9q877khqr38-python3.14-asgi-correlation-id-5.0.1
