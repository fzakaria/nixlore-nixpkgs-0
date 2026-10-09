From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vllm: 0.28.0 -> 0.29.0
Date: Fri, 09 Oct 2026 06:32:06 +0000
Message-ID: <571401.c6075689141@nixpkgs.nixlore.dev>
In-Reply-To: <571401@nixpkgs.nixlore.dev>
References: <571401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571401#issuecomment-6075689141
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 571401`
Commit: `7f4cfba0ab7c586ac8fb12a6ea65b6c4c2d62db8`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- python313Packages.kserve

  :white_check_mark: 3 packages built:

- python313Packages.torchrl
- python313Packages.vllm
- vllm

---

python313Packages.kserve
<pre>test/test_server.py::TestV2Endpoints::test_requested_output
  /nix/store/cx35llv4k3h2yv037vsjfl9ikgkh2v2g-python3.13-fastapi-0.141.1/lib/python3.13/site-packages/fastapi/routing.py:144: FastAPIDeprecationWarning: ORJSONResponse is deprecated, FastAPI now serializes data directly to JSON bytes via Pydantic when a return type or response model is set, which is faster and doesn&#x27;t need a custom response class. Read more in the FastAPI docs: https://fastapi.tiangolo.com/advanced/custom-response/#orjson-or-response-model and https://fastapi.tiangolo.com/tutorial/response-model/
    response = await f(request)

test/test_server.py::TestTFHttpServerLoadAndUnLoadFailure::test_unload_fail
test/test_server.py::TestTFHttpServerLoadAndUnLoadFailure::test_load_fail
  /nix/store/09gx6dvrkrg4i3wmnssk8c5qfzb3h5nr-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/fixtures.py:1313: PytestRemovedIn10Warning: Class-scoped fixture defined as instance method is deprecated.
  Instance attributes set in this fixture will NOT be visible to test methods,
  as each test gets a new instance while the fixture runs only once per class.
  Use @classmethod decorator and set attributes on cls instead.
  See https://docs.pytest.org/en/stable/deprecations.html#class-scoped-fixture-as-instance-method
    fixturefunc = resolve_fixture_function(fixturedef, request)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR test/test_dataplane.py - ImportError while importing test module &#x27;/build/source/python/kserve/test/t...
ERROR test/test_model_repository.py - ImportError while importing test module &#x27;/build/source/python/kserve/test/t...
ERROR test/test_openai_completion.py - ImportError while importing test module &#x27;/build/source/python/kserve/test/t...
ERROR test/test_openai_encoder.py - ImportError while importing test module &#x27;/build/source/python/kserve/test/t...
================ 236 passed, 1240 warnings, 4 errors in 33.73s =================</pre>
