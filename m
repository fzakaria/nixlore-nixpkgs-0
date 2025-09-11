From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.thinqconnect: 1.0.7 -> 1.0.8
Date: Thu, 11 Sep 2025 19:18:04 +0000
Message-ID: <442133.c3282327884@nixpkgs.nixlore.dev>
In-Reply-To: <442133@nixpkgs.nixlore.dev>
References: <442133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442133#issuecomment-3282327884
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 442133`
Commit: `9b6283aee835d379c3ce42feeb621f236a361af3`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-component-tests.lg_thinq

  :white_check_mark: 4 packages built:

- python312Packages.thinqconnect
- python312Packages.thinqconnect.dist
- python313Packages.thinqconnect
- python313Packages.thinqconnect.dist

---

Error logs: `x86_64-linux`

home-assistant-component-tests.lg_thinq
<pre>    File &quot;/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/lib/python3.13/asyncio/events.py&quot;, line 89, in _run
      self._context.run(self._callback, *self._args)
    File &quot;/nix/store/lmrl9vdacc43wgi439rd5y835zg24kvr-python3.13-thinqconnect-1.0.8/lib/python3.13/site-packages/thinqconnect/integration/homeassistant/api.py&quot;, line 980, in _async_create_ha_bridges
      energy_profile.get(&quot;message&quot;),
    File &quot;/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/lib/python3.13/unittest/mock.py&quot;, line 1169, in __call__
      return self._mock_call(*args, **kwargs)
    File &quot;/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/lib/python3.13/unittest/mock.py&quot;, line 1173, in _mock_call
      return self._execute_mock_call(*args, **kwargs)
    _LOGGER.debug(
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
1 snapshot failed. 32 snapshots passed. 1 snapshot unused.

Re-run pytest with --snapshot-update to delete unused snapshots.
=========================== short test summary info ============================
FAILED tests/components/lg_thinq/test_climate.py::test_climate_entities[air_conditioner] - AssertionError: assert [+ received] == [- snapshot]
=================== 1 failed, 15 passed, 7 warnings in 1.23s ===================</pre>
