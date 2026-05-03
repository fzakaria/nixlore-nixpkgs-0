From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.django-health-check: 3.20.8 -> 4.4.1; add optional-dependencies
Date: Sun, 03 May 2026 03:11:22 +0000
Message-ID: <511899.c4365277574@nixpkgs.nixlore.dev>
In-Reply-To: <511899@nixpkgs.nixlore.dev>
References: <511899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511899#issuecomment-4365277574
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 511899`
Commit: [`6a649c119621631cc21e9f8e95092b5c523e90eb`](https://github.com/NixOS/nixpkgs/commit/6a649c119621631cc21e9f8e95092b5c523e90eb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6a649c119621631cc21e9f8e95092b5c523e90eb..pull/511899/head))
Merge: [`cc508ef0438f590d683a1c08c5afeb78c72c59ca`](https://github.com/NixOS/nixpkgs/commit/cc508ef0438f590d683a1c08c5afeb78c72c59ca)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/25268353408

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-511899-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/cak0mmdbfwrcba6i2qz5axd2byh1zgmh-python3.13-django-health-check-4.4.0 \
  /nix/store/j45fpf2cvspr97yc2516514xrcs6h2sx-python3.13-django-health-check-4.4.0-dist \
  /nix/store/blkz40mvac5nwd8hwwm4107llfdyfgl7-python3.14-django-health-check-4.4.0 \
  /nix/store/c9y6j8q8j40k38cagj2s6xc7pza8h7kq-python3.14-django-health-check-4.4.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-511899-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/w9vg6b9sgz84gf21p1ahaw00035xig6v-python3.13-django-health-check-4.4.0 \
  /nix/store/34j5c6898753s9q8h5hzwqin8gk4bx65-python3.13-django-health-check-4.4.0-dist \
  /nix/store/snmxb320nwph3c127nhg23rglgmb43q5-python3.14-django-health-check-4.4.0 \
  /nix/store/5yzjdc6kif30kpdbsyxkpdgw3ipc5ag3-python3.14-django-health-check-4.4.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.django-health-check
- python313Packages.django-health-check.dist
- python314Packages.django-health-check
- python314Packages.django-health-check.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.django-health-check
- python313Packages.django-health-check.dist
- python314Packages.django-health-check
- python314Packages.django-health-check.dist

---
### `x86_64-darwin` (sandbox = false)

  :x: 4 packages failed to build:

- python313Packages.django-health-check
- python313Packages.django-health-check.dist
- python314Packages.django-health-check
- python314Packages.django-health-check.dist

---

Error logs: `x86_64-darwin`

python313Packages.django-health-check
<pre>
        if not self.create and original is DEFAULT:
&gt;           raise AttributeError(
                &quot;%s does not have the attribute %r&quot; % (target, name)
            )
E           AttributeError: &lt;module &#x27;psutil&#x27; from &#x27;/nix/store/hmr4acv78lwnfll7ddshk4ihvkz7l9ms-python3.13-psutil-7.2.2/lib/python3.13/site-packages/psutil/__init__.py&#x27;&gt; does not have the attribute &#x27;sensors_temperatures&#x27;

/nix/store/mgd8qy2z9xj5y7lkrfw1zw2l6adanc1d-python3-3.13.12/lib/python3.13/unittest/mock.py:1467: AttributeError
=========================== short test summary info ============================
FAILED tests/contrib/test_psutil.py::TestMemory::test_check_status__min_memory_available_exceeded - TypeError: svmem.__new__() got an unexpected keyword argument &#x27;buffers&#x27;
FAILED tests/contrib/test_psutil.py::TestMemory::test_check_status__max_memory_usage_exceeded - TypeError: svmem.__new__() got an unexpected keyword argument &#x27;buffers&#x27;
FAILED tests/contrib/test_psutil.py::TestMemory::test_check_status__memory_checks_disabled - TypeError: svmem.__new__() got an unexpected keyword argument &#x27;buffers&#x27;
FAILED tests/contrib/test_psutil.py::TestTemperature::test_run_check__temperature_ok_with_device - AttributeError: &lt;module &#x27;psutil&#x27; from &#x27;/nix/store/hmr4acv78lwnfll7ddshk4ihv...
FAILED tests/contrib/test_psutil.py::TestTemperature::test_check_status__temperature_exceeds_max - AttributeError: &lt;module &#x27;psutil&#x27; from &#x27;/nix/store/hmr4acv78lwnfll7ddshk4ihv...
FAILED tests/contrib/test_psutil.py::TestTemperature::test_check_status__temperature_exceeds_sensor_high - AttributeError: &lt;module &#x27;psutil&#x27; from &#x27;/nix/store/hmr4acv78lwnfll7ddshk4ihv...
FAILED tests/contrib/test_psutil.py::TestTemperature::test_check_status__temperature_all_devices - AttributeError: &lt;module &#x27;psutil&#x27; from &#x27;/nix/store/hmr4acv78lwnfll7ddshk4ihv...
FAILED tests/contrib/test_psutil.py::TestTemperature::test_check_status__temperature_device_not_found - AttributeError: &lt;module &#x27;psutil&#x27; from &#x27;/nix/store/hmr4acv78lwnfll7ddshk4ihv...
FAILED tests/contrib/test_psutil.py::TestTemperature::test_check_status__temperature_not_available - AttributeError: &lt;module &#x27;psutil&#x27; from &#x27;/nix/store/hmr4acv78lwnfll7ddshk4ihv...
FAILED tests/contrib/test_psutil.py::TestTemperature::test_check_status__temperature_multiple_sensors_in_device - AttributeError: &lt;module &#x27;psutil&#x27; from &#x27;/nix/store/hmr4acv78lwnfll7ddshk4ihv...
========== 10 failed, 174 passed, 24 skipped, 3 deselected in 10.61s ===========</pre>

python314Packages.django-health-check
<pre>
        if not self.create and original is DEFAULT:
&gt;           raise AttributeError(
                &quot;%s does not have the attribute %r&quot; % (target, name)
            )
E           AttributeError: &lt;module &#x27;psutil&#x27; from &#x27;/nix/store/zg0382b2bhjrlpm751bby3wh4c6bd7pm-python3.14-psutil-7.2.2/lib/python3.14/site-packages/psutil/__init__.py&#x27;&gt; does not have the attribute &#x27;sensors_temperatures&#x27;

/nix/store/9fbffrjs4wd3cy9ami06bdzvdh2fzkgk-python3-3.14.3/lib/python3.14/unittest/mock.py:1473: AttributeError
=========================== short test summary info ============================
FAILED tests/contrib/test_psutil.py::TestMemory::test_check_status__min_memory_available_exceeded - TypeError: svmem.__new__() got an unexpected keyword argument &#x27;buffers&#x27;
FAILED tests/contrib/test_psutil.py::TestMemory::test_check_status__max_memory_usage_exceeded - TypeError: svmem.__new__() got an unexpected keyword argument &#x27;buffers&#x27;
FAILED tests/contrib/test_psutil.py::TestMemory::test_check_status__memory_checks_disabled - TypeError: svmem.__new__() got an unexpected keyword argument &#x27;buffers&#x27;
FAILED tests/contrib/test_psutil.py::TestTemperature::test_run_check__temperature_ok_with_device - AttributeError: &lt;module &#x27;psutil&#x27; from &#x27;/nix/store/zg0382b2bhjrlpm751bby3wh4...
FAILED tests/contrib/test_psutil.py::TestTemperature::test_check_status__temperature_exceeds_max - AttributeError: &lt;module &#x27;psutil&#x27; from &#x27;/nix/store/zg0382b2bhjrlpm751bby3wh4...
FAILED tests/contrib/test_psutil.py::TestTemperature::test_check_status__temperature_exceeds_sensor_high - AttributeError: &lt;module &#x27;psutil&#x27; from &#x27;/nix/store/zg0382b2bhjrlpm751bby3wh4...
FAILED tests/contrib/test_psutil.py::TestTemperature::test_check_status__temperature_all_devices - AttributeError: &lt;module &#x27;psutil&#x27; from &#x27;/nix/store/zg0382b2bhjrlpm751bby3wh4...
FAILED tests/contrib/test_psutil.py::TestTemperature::test_check_status__temperature_device_not_found - AttributeError: &lt;module &#x27;psutil&#x27; from &#x27;/nix/store/zg0382b2bhjrlpm751bby3wh4...
FAILED tests/contrib/test_psutil.py::TestTemperature::test_check_status__temperature_not_available - AttributeError: &lt;module &#x27;psutil&#x27; from &#x27;/nix/store/zg0382b2bhjrlpm751bby3wh4...
FAILED tests/contrib/test_psutil.py::TestTemperature::test_check_status__temperature_multiple_sensors_in_device - AttributeError: &lt;module &#x27;psutil&#x27; from &#x27;/nix/store/zg0382b2bhjrlpm751bby3wh4...
========== 10 failed, 174 passed, 24 skipped, 3 deselected in 11.01s ===========</pre>

---
### `aarch64-darwin` (sandbox = false)

  :x: 4 packages failed to build:

- python313Packages.django-health-check
- python313Packages.django-health-check.dist
- python314Packages.django-health-check
- python314Packages.django-health-check.dist

---

Error logs: `aarch64-darwin`

python313Packages.django-health-check
<pre>
        if not self.create and original is DEFAULT:
&gt;           raise AttributeError(
                &quot;%s does not have the attribute %r&quot; % (target, name)
            )
E           AttributeError: &lt;module &#x27;psutil&#x27; from &#x27;/nix/store/2l9lkhlf5sm66ivya55l8bnby9j1sj8p-python3.13-psutil-7.2.2/lib/python3.13/site-packages/psutil/__init__.py&#x27;&gt; does not have the attribute &#x27;sensors_temperatures&#x27;

/nix/store/kwnbzccaiqi6iwdchcy6xc8br4x9hn0j-python3-3.13.12/lib/python3.13/unittest/mock.py:1467: AttributeError
=========================== short test summary info ============================
FAILED tests/contrib/test_psutil.py::TestMemory::test_check_status__min_memory_available_exceeded - TypeError: svmem.__new__() got an unexpected keyword argument &#x27;buffers&#x27;
FAILED tests/contrib/test_psutil.py::TestMemory::test_check_status__max_memory_usage_exceeded - TypeError: svmem.__new__() got an unexpected keyword argument &#x27;buffers&#x27;
FAILED tests/contrib/test_psutil.py::TestMemory::test_check_status__memory_checks_disabled - TypeError: svmem.__new__() got an unexpected keyword argument &#x27;buffers&#x27;
FAILED tests/contrib/test_psutil.py::TestTemperature::test_run_check__temperature_ok_with_device - AttributeError: &lt;module &#x27;psutil&#x27; from &#x27;/nix/store/2l9lkhlf5sm66ivya55l8bnby...
FAILED tests/contrib/test_psutil.py::TestTemperature::test_check_status__temperature_exceeds_max - AttributeError: &lt;module &#x27;psutil&#x27; from &#x27;/nix/store/2l9lkhlf5sm66ivya55l8bnby...
FAILED tests/contrib/test_psutil.py::TestTemperature::test_check_status__temperature_exceeds_sensor_high - AttributeError: &lt;module &#x27;psutil&#x27; from &#x27;/nix/store/2l9lkhlf5sm66ivya55l8bnby...
FAILED tests/contrib/test_psutil.py::TestTemperature::test_check_status__temperature_all_devices - AttributeError: &lt;module &#x27;psutil&#x27; from &#x27;/nix/store/2l9lkhlf5sm66ivya55l8bnby...
FAILED tests/contrib/test_psutil.py::TestTemperature::test_check_status__temperature_device_not_found - AttributeError: &lt;module &#x27;psutil&#x27; from &#x27;/nix/store/2l9lkhlf5sm66ivya55l8bnby...
FAILED tests/contrib/test_psutil.py::TestTemperature::test_check_status__temperature_not_available - AttributeError: &lt;module &#x27;psutil&#x27; from &#x27;/nix/store/2l9lkhlf5sm66ivya55l8bnby...
FAILED tests/contrib/test_psutil.py::TestTemperature::test_check_status__temperature_multiple_sensors_in_device - AttributeError: &lt;module &#x27;psutil&#x27; from &#x27;/nix/store/2l9lkhlf5sm66ivya55l8bnby...
=========== 10 failed, 174 passed, 24 skipped, 3 deselected in 8.62s ===========</pre>

python314Packages.django-health-check
<pre>
        if not self.create and original is DEFAULT:
&gt;           raise AttributeError(
                &quot;%s does not have the attribute %r&quot; % (target, name)
            )
E           AttributeError: &lt;module &#x27;psutil&#x27; from &#x27;/nix/store/l3ag1q6s14zc4a6mg1k2isrm00palqv5-python3.14-psutil-7.2.2/lib/python3.14/site-packages/psutil/__init__.py&#x27;&gt; does not have the attribute &#x27;sensors_temperatures&#x27;

/nix/store/4bnf42zl2pw977ryf95g851iz7spd9zc-python3-3.14.3/lib/python3.14/unittest/mock.py:1473: AttributeError
=========================== short test summary info ============================
FAILED tests/contrib/test_psutil.py::TestMemory::test_check_status__min_memory_available_exceeded - TypeError: svmem.__new__() got an unexpected keyword argument &#x27;buffers&#x27;
FAILED tests/contrib/test_psutil.py::TestMemory::test_check_status__max_memory_usage_exceeded - TypeError: svmem.__new__() got an unexpected keyword argument &#x27;buffers&#x27;
FAILED tests/contrib/test_psutil.py::TestMemory::test_check_status__memory_checks_disabled - TypeError: svmem.__new__() got an unexpected keyword argument &#x27;buffers&#x27;
FAILED tests/contrib/test_psutil.py::TestTemperature::test_run_check__temperature_ok_with_device - AttributeError: &lt;module &#x27;psutil&#x27; from &#x27;/nix/store/l3ag1q6s14zc4a6mg1k2isrm0...
FAILED tests/contrib/test_psutil.py::TestTemperature::test_check_status__temperature_exceeds_max - AttributeError: &lt;module &#x27;psutil&#x27; from &#x27;/nix/store/l3ag1q6s14zc4a6mg1k2isrm0...
FAILED tests/contrib/test_psutil.py::TestTemperature::test_check_status__temperature_exceeds_sensor_high - AttributeError: &lt;module &#x27;psutil&#x27; from &#x27;/nix/store/l3ag1q6s14zc4a6mg1k2isrm0...
FAILED tests/contrib/test_psutil.py::TestTemperature::test_check_status__temperature_all_devices - AttributeError: &lt;module &#x27;psutil&#x27; from &#x27;/nix/store/l3ag1q6s14zc4a6mg1k2isrm0...
FAILED tests/contrib/test_psutil.py::TestTemperature::test_check_status__temperature_device_not_found - AttributeError: &lt;module &#x27;psutil&#x27; from &#x27;/nix/store/l3ag1q6s14zc4a6mg1k2isrm0...
FAILED tests/contrib/test_psutil.py::TestTemperature::test_check_status__temperature_not_available - AttributeError: &lt;module &#x27;psutil&#x27; from &#x27;/nix/store/l3ag1q6s14zc4a6mg1k2isrm0...
FAILED tests/contrib/test_psutil.py::TestTemperature::test_check_status__temperature_multiple_sensors_in_device - AttributeError: &lt;module &#x27;psutil&#x27; from &#x27;/nix/store/l3ag1q6s14zc4a6mg1k2isrm0...
=========== 10 failed, 174 passed, 24 skipped, 3 deselected in 9.15s ===========</pre>
