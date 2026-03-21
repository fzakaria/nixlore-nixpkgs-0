From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] routersploit, python3Packages.threat9-test-bed: fixes
Date: Sat, 21 Mar 2026 02:16:47 +0000
Message-ID: <499454.c4101853793@nixpkgs.nixlore.dev>
In-Reply-To: <499454@nixpkgs.nixlore.dev>
References: <499454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499454#issuecomment-4101853793
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 499454`
Commit: [`fab265c4a0d8aff6d9ab70790bbdbb2bbf83a00f`](https://github.com/NixOS/nixpkgs/commit/fab265c4a0d8aff6d9ab70790bbdbb2bbf83a00f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fab265c4a0d8aff6d9ab70790bbdbb2bbf83a00f..pull/499454/head))
Merge: [`31f77bf4307d7d68304dc830e9546cc169ef0824`](https://github.com/NixOS/nixpkgs/commit/31f77bf4307d7d68304dc830e9546cc169ef0824)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23369751640

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-499454-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/qzf676dj2j9mr2fil2ac416ajg4lnf5j-python3.13-threat9-test-bed-0.6.0 \
  /nix/store/sacgqwhrxfhzdlz7ga68sap946jv9rpc-python3.13-threat9-test-bed-0.6.0-dist \
  /nix/store/8r5g777j6mi8p3r8pc4mmi7czmgiv28d-python3.14-threat9-test-bed-0.6.0 \
  /nix/store/9nya946gsknkwbklkpmvarva8g1mvdkc-python3.14-threat9-test-bed-0.6.0-dist \
  /nix/store/670dybp6fmm7m0x4bxr3vvhqw9fspwa5-routersploit-3.4.7 \
  /nix/store/jcbgsbgm0jf4wvp93dd9985zyf9hq3w8-routersploit-3.4.7-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-499454-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/1z3r52qab95x0q3bfngli2p9i0czxl6v-python3.13-threat9-test-bed-0.6.0 \
  /nix/store/cbr097mg2phlvmx34f8cajw0yrni4wj4-python3.13-threat9-test-bed-0.6.0-dist \
  /nix/store/0146f0hzd6gly3jkfgx2bgvrn941v4ky-python3.14-threat9-test-bed-0.6.0 \
  /nix/store/3yc8kkwvg0gq5r7arqgv0klq3vjgda0w-python3.14-threat9-test-bed-0.6.0-dist \
  /nix/store/6w1rmksljc7hbsyd9b29nxdbbqh6bwzq-routersploit-3.4.7 \
  /nix/store/hl2cq896cj8p7jzys2svh2jy0332igzn-routersploit-3.4.7-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-499454-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/i5ndl092jyy2sz73qwbm6ppfxydapwfb-python3.13-threat9-test-bed-0.6.0 \
  /nix/store/gz29cwwg7y1abzv74si538fa55l7vc4a-python3.13-threat9-test-bed-0.6.0-dist \
  /nix/store/5r1l67wcav6vq7msrz3v5hci3fznszy1-routersploit-3.4.7 \
  /nix/store/0fx6rvfg6nahja3zdaal55s6afciwlq1-routersploit-3.4.7-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-499454-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/c3kcrylnr93gvlawp86h86ww49bbc1ca-python3.13-threat9-test-bed-0.6.0 \
  /nix/store/20jp1k8rc619sdb49zh4nillgqzkj00n-python3.13-threat9-test-bed-0.6.0-dist \
  /nix/store/rjq8dk39j3sir9pad13683skvb9qhpvm-routersploit-3.4.7 \
  /nix/store/51j9vhb285cfgkpdp9b7gimiygf8rcv9-routersploit-3.4.7-dist
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- python313Packages.threat9-test-bed
- python313Packages.threat9-test-bed.dist
- python314Packages.threat9-test-bed
- python314Packages.threat9-test-bed.dist
- routersploit
- routersploit.dist

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- python313Packages.threat9-test-bed
- python313Packages.threat9-test-bed.dist
- python314Packages.threat9-test-bed
- python314Packages.threat9-test-bed.dist
- routersploit
- routersploit.dist

---
### `x86_64-darwin` (sandbox = false)

  :x: 2 packages failed to build:

- python314Packages.threat9-test-bed
- python314Packages.threat9-test-bed.dist

  :white_check_mark: 4 packages built:

- python313Packages.threat9-test-bed
- python313Packages.threat9-test-bed.dist
- routersploit
- routersploit.dist

---

Error logs: `x86_64-darwin`

python314Packages.threat9-test-bed
<pre>  /nix/build/nix-10240-3932148835/source/tests/service_mocks/test_telnet_service_mock.py:73: SyntaxWarning: &quot;\$&quot; is an invalid escape sequence. Such sequences will not work in the future. Did you mean &quot;\\$&quot;? A raw string is also an option.
    tn.expect([login + b&quot;@target:~\$&quot;], 1.0)

tests/service_mocks/test_telnet_service_mock.py:108
  /nix/build/nix-10240-3932148835/source/tests/service_mocks/test_telnet_service_mock.py:108: SyntaxWarning: &quot;\$&quot; is an invalid escape sequence. Such sequences will not work in the future. Did you mean &quot;\\$&quot;? A raw string is also an option.
    _, match_object, foo = tn.expect([login + b&quot;@target:~\$&quot;], 1.0)

tests/service_mocks/test_telnet_service_mock.py:1
  /nix/build/nix-10240-3932148835/source/tests/service_mocks/test_telnet_service_mock.py:1: DeprecationWarning: telnetlib was removed in Python 3.13. Please be aware that you are currently NOT using standard &#x27;telnetlib&#x27;, but instead a separately installed &#x27;standard-telnetlib&#x27;.
    from telnetlib import Telnet

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/service_mocks/test_http_scenario_service.py::test_http_scenario_service_trash - OSError: [Errno 48] Address already in use
FAILED tests/service_mocks/test_http_scenario_service.py::test_http_scenario_service_empty_response - OSError: [Errno 48] Address already in use
FAILED tests/service_mocks/test_http_scenario_service.py::test_http_scenario_service_error - OSError: [Errno 48] Address already in use
FAILED tests/service_mocks/test_http_scenario_service.py::test_http_scenario_service_found - OSError: [Errno 48] Address already in use
FAILED tests/service_mocks/test_http_scenario_service.py::test_http_scenario_service_not_found - OSError: [Errno 48] Address already in use
FAILED tests/service_mocks/test_http_scenario_service.py::test_http_scenario_service_redirect - OSError: [Errno 48] Address already in use
============ 6 failed, 8 passed, 3 deselected, 4 warnings in 4.29s =============</pre>

---
### `aarch64-darwin` (sandbox = false)

  :x: 2 packages failed to build:

- python314Packages.threat9-test-bed
- python314Packages.threat9-test-bed.dist

  :white_check_mark: 4 packages built:

- python313Packages.threat9-test-bed
- python313Packages.threat9-test-bed.dist
- routersploit
- routersploit.dist

---

Error logs: `aarch64-darwin`

python314Packages.threat9-test-bed
<pre>  /nix/build/nix-38521-1574558653/source/tests/service_mocks/test_telnet_service_mock.py:73: SyntaxWarning: &quot;\$&quot; is an invalid escape sequence. Such sequences will not work in the future. Did you mean &quot;\\$&quot;? A raw string is also an option.
    tn.expect([login + b&quot;@target:~\$&quot;], 1.0)

tests/service_mocks/test_telnet_service_mock.py:108
  /nix/build/nix-38521-1574558653/source/tests/service_mocks/test_telnet_service_mock.py:108: SyntaxWarning: &quot;\$&quot; is an invalid escape sequence. Such sequences will not work in the future. Did you mean &quot;\\$&quot;? A raw string is also an option.
    _, match_object, foo = tn.expect([login + b&quot;@target:~\$&quot;], 1.0)

tests/service_mocks/test_telnet_service_mock.py:1
  /nix/build/nix-38521-1574558653/source/tests/service_mocks/test_telnet_service_mock.py:1: DeprecationWarning: telnetlib was removed in Python 3.13. Please be aware that you are currently NOT using standard &#x27;telnetlib&#x27;, but instead a separately installed &#x27;standard-telnetlib&#x27;.
    from telnetlib import Telnet

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/service_mocks/test_http_scenario_service.py::test_http_scenario_service_trash - OSError: [Errno 48] Address already in use
FAILED tests/service_mocks/test_http_scenario_service.py::test_http_scenario_service_empty_response - OSError: [Errno 48] Address already in use
FAILED tests/service_mocks/test_http_scenario_service.py::test_http_scenario_service_error - OSError: [Errno 48] Address already in use
FAILED tests/service_mocks/test_http_scenario_service.py::test_http_scenario_service_found - OSError: [Errno 48] Address already in use
FAILED tests/service_mocks/test_http_scenario_service.py::test_http_scenario_service_not_found - OSError: [Errno 48] Address already in use
FAILED tests/service_mocks/test_http_scenario_service.py::test_http_scenario_service_redirect - OSError: [Errno 48] Address already in use
============ 6 failed, 8 passed, 3 deselected, 4 warnings in 2.20s =============</pre>
