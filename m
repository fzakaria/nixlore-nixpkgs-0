From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] routersploit, python3Packages.threat9-test-bed: fixes
Date: Sat, 21 Mar 2026 00:54:39 +0000
Message-ID: <499454.c4101669262@nixpkgs.nixlore.dev>
In-Reply-To: <499454@nixpkgs.nixlore.dev>
References: <499454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499454#issuecomment-4101669262
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 499454`
Commit: [`fab265c4a0d8aff6d9ab70790bbdbb2bbf83a00f`](https://github.com/NixOS/nixpkgs/commit/fab265c4a0d8aff6d9ab70790bbdbb2bbf83a00f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fab265c4a0d8aff6d9ab70790bbdbb2bbf83a00f..pull/499454/head))
Merge: [`31f77bf4307d7d68304dc830e9546cc169ef0824`](https://github.com/NixOS/nixpkgs/commit/31f77bf4307d7d68304dc830e9546cc169ef0824)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23368362518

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
### `x86_64-darwin` (sandbox = relaxed)

  :x: 6 packages failed to build:

- python313Packages.threat9-test-bed
- python313Packages.threat9-test-bed.dist
- python314Packages.threat9-test-bed
- python314Packages.threat9-test-bed.dist
- routersploit
- routersploit.dist

---

Error logs: `x86_64-darwin`

python313Packages.threat9-test-bed
<pre>  /nix/build/nix-11362-3307839442/source/tests/service_mocks/test_telnet_service_mock.py:1: DeprecationWarning: telnetlib was removed in Python 3.13. Please be aware that you are currently NOT using standard &#x27;telnetlib&#x27;, but instead a separately installed &#x27;standard-telnetlib&#x27;.
    from telnetlib import Telnet

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/service_mocks/test_http_scenario_service.py::test_http_scenario_service_trash - PermissionError: [Errno 1] Operation not permitted
FAILED tests/service_mocks/test_http_scenario_service.py::test_http_scenario_service_empty_response - PermissionError: [Errno 1] Operation not permitted
FAILED tests/service_mocks/test_http_scenario_service.py::test_http_scenario_service_error - PermissionError: [Errno 1] Operation not permitted
FAILED tests/service_mocks/test_http_scenario_service.py::test_http_scenario_service_found - PermissionError: [Errno 1] Operation not permitted
FAILED tests/service_mocks/test_http_scenario_service.py::test_http_scenario_service_not_found - PermissionError: [Errno 1] Operation not permitted
FAILED tests/service_mocks/test_http_scenario_service.py::test_http_scenario_service_redirect - PermissionError: [Errno 1] Operation not permitted
FAILED tests/service_mocks/test_http_scenario_service.py::test_http_scenario_service_random_port - PermissionError: [Errno 1] Operation not permitted
FAILED tests/service_mocks/test_tcp_service_mock.py::test_tcp_service_mock_get_command_mock - PermissionError: [Errno 1] Operation not permitted
FAILED tests/service_mocks/test_telnet_service_mock.py::test_telnet_service_mock_not_authorized - PermissionError: [Errno 1] Operation not permitted
FAILED tests/service_mocks/test_telnet_service_mock.py::test_telnet_service_mock_generic - PermissionError: [Errno 1] Operation not permitted
FAILED tests/service_mocks/test_telnet_service_mock.py::test_telnet_service_mock_authorized - PermissionError: [Errno 1] Operation not permitted
FAILED tests/service_mocks/test_telnet_service_mock.py::test_telnet_service_mock_add_credentials - PermissionError: [Errno 1] Operation not permitted
FAILED tests/service_mocks/test_telnet_service_mock.py::test_telnet_service_mock_add_banner - PermissionError: [Errno 1] Operation not permitted
FAILED tests/service_mocks/test_udp_service_mock.py::test_udp_service_mock_add_banner - PermissionError: [Errno 1] Operation not permitted
================= 14 failed, 3 deselected, 4 warnings in 2.75s =================</pre>

python314Packages.threat9-test-bed
<pre>  /nix/build/nix-11362-3307839443/source/tests/service_mocks/test_telnet_service_mock.py:1: DeprecationWarning: telnetlib was removed in Python 3.13. Please be aware that you are currently NOT using standard &#x27;telnetlib&#x27;, but instead a separately installed &#x27;standard-telnetlib&#x27;.
    from telnetlib import Telnet

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/service_mocks/test_http_scenario_service.py::test_http_scenario_service_trash - PermissionError: [Errno 1] Operation not permitted
FAILED tests/service_mocks/test_http_scenario_service.py::test_http_scenario_service_empty_response - PermissionError: [Errno 1] Operation not permitted
FAILED tests/service_mocks/test_http_scenario_service.py::test_http_scenario_service_error - PermissionError: [Errno 1] Operation not permitted
FAILED tests/service_mocks/test_http_scenario_service.py::test_http_scenario_service_found - PermissionError: [Errno 1] Operation not permitted
FAILED tests/service_mocks/test_http_scenario_service.py::test_http_scenario_service_not_found - PermissionError: [Errno 1] Operation not permitted
FAILED tests/service_mocks/test_http_scenario_service.py::test_http_scenario_service_redirect - PermissionError: [Errno 1] Operation not permitted
FAILED tests/service_mocks/test_http_scenario_service.py::test_http_scenario_service_random_port - PermissionError: [Errno 1] Operation not permitted
FAILED tests/service_mocks/test_tcp_service_mock.py::test_tcp_service_mock_get_command_mock - PermissionError: [Errno 1] Operation not permitted
FAILED tests/service_mocks/test_telnet_service_mock.py::test_telnet_service_mock_not_authorized - PermissionError: [Errno 1] Operation not permitted
FAILED tests/service_mocks/test_telnet_service_mock.py::test_telnet_service_mock_generic - PermissionError: [Errno 1] Operation not permitted
FAILED tests/service_mocks/test_telnet_service_mock.py::test_telnet_service_mock_authorized - PermissionError: [Errno 1] Operation not permitted
FAILED tests/service_mocks/test_telnet_service_mock.py::test_telnet_service_mock_add_credentials - PermissionError: [Errno 1] Operation not permitted
FAILED tests/service_mocks/test_telnet_service_mock.py::test_telnet_service_mock_add_banner - PermissionError: [Errno 1] Operation not permitted
FAILED tests/service_mocks/test_udp_service_mock.py::test_udp_service_mock_add_banner - PermissionError: [Errno 1] Operation not permitted
================= 14 failed, 3 deselected, 4 warnings in 2.66s =================</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 6 packages failed to build:

- python313Packages.threat9-test-bed
- python313Packages.threat9-test-bed.dist
- python314Packages.threat9-test-bed
- python314Packages.threat9-test-bed.dist
- routersploit
- routersploit.dist

---

Error logs: `aarch64-darwin`

python313Packages.threat9-test-bed
<pre>  /nix/build/nix-41391-470935749/source/tests/service_mocks/test_telnet_service_mock.py:1: DeprecationWarning: telnetlib was removed in Python 3.13. Please be aware that you are currently NOT using standard &#x27;telnetlib&#x27;, but instead a separately installed &#x27;standard-telnetlib&#x27;.
    from telnetlib import Telnet

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/service_mocks/test_http_scenario_service.py::test_http_scenario_service_trash - PermissionError: [Errno 1] Operation not permitted
FAILED tests/service_mocks/test_http_scenario_service.py::test_http_scenario_service_empty_response - PermissionError: [Errno 1] Operation not permitted
FAILED tests/service_mocks/test_http_scenario_service.py::test_http_scenario_service_error - PermissionError: [Errno 1] Operation not permitted
FAILED tests/service_mocks/test_http_scenario_service.py::test_http_scenario_service_found - PermissionError: [Errno 1] Operation not permitted
FAILED tests/service_mocks/test_http_scenario_service.py::test_http_scenario_service_not_found - PermissionError: [Errno 1] Operation not permitted
FAILED tests/service_mocks/test_http_scenario_service.py::test_http_scenario_service_redirect - PermissionError: [Errno 1] Operation not permitted
FAILED tests/service_mocks/test_http_scenario_service.py::test_http_scenario_service_random_port - PermissionError: [Errno 1] Operation not permitted
FAILED tests/service_mocks/test_tcp_service_mock.py::test_tcp_service_mock_get_command_mock - PermissionError: [Errno 1] Operation not permitted
FAILED tests/service_mocks/test_telnet_service_mock.py::test_telnet_service_mock_not_authorized - PermissionError: [Errno 1] Operation not permitted
FAILED tests/service_mocks/test_telnet_service_mock.py::test_telnet_service_mock_generic - PermissionError: [Errno 1] Operation not permitted
FAILED tests/service_mocks/test_telnet_service_mock.py::test_telnet_service_mock_authorized - PermissionError: [Errno 1] Operation not permitted
FAILED tests/service_mocks/test_telnet_service_mock.py::test_telnet_service_mock_add_credentials - PermissionError: [Errno 1] Operation not permitted
FAILED tests/service_mocks/test_telnet_service_mock.py::test_telnet_service_mock_add_banner - PermissionError: [Errno 1] Operation not permitted
FAILED tests/service_mocks/test_udp_service_mock.py::test_udp_service_mock_add_banner - PermissionError: [Errno 1] Operation not permitted
================= 14 failed, 3 deselected, 4 warnings in 0.77s =================</pre>

python314Packages.threat9-test-bed
<pre>  /nix/build/nix-41391-470935750/source/tests/service_mocks/test_telnet_service_mock.py:1: DeprecationWarning: telnetlib was removed in Python 3.13. Please be aware that you are currently NOT using standard &#x27;telnetlib&#x27;, but instead a separately installed &#x27;standard-telnetlib&#x27;.
    from telnetlib import Telnet

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/service_mocks/test_http_scenario_service.py::test_http_scenario_service_trash - PermissionError: [Errno 1] Operation not permitted
FAILED tests/service_mocks/test_http_scenario_service.py::test_http_scenario_service_empty_response - PermissionError: [Errno 1] Operation not permitted
FAILED tests/service_mocks/test_http_scenario_service.py::test_http_scenario_service_error - PermissionError: [Errno 1] Operation not permitted
FAILED tests/service_mocks/test_http_scenario_service.py::test_http_scenario_service_found - PermissionError: [Errno 1] Operation not permitted
FAILED tests/service_mocks/test_http_scenario_service.py::test_http_scenario_service_not_found - PermissionError: [Errno 1] Operation not permitted
FAILED tests/service_mocks/test_http_scenario_service.py::test_http_scenario_service_redirect - PermissionError: [Errno 1] Operation not permitted
FAILED tests/service_mocks/test_http_scenario_service.py::test_http_scenario_service_random_port - PermissionError: [Errno 1] Operation not permitted
FAILED tests/service_mocks/test_tcp_service_mock.py::test_tcp_service_mock_get_command_mock - PermissionError: [Errno 1] Operation not permitted
FAILED tests/service_mocks/test_telnet_service_mock.py::test_telnet_service_mock_not_authorized - PermissionError: [Errno 1] Operation not permitted
FAILED tests/service_mocks/test_telnet_service_mock.py::test_telnet_service_mock_generic - PermissionError: [Errno 1] Operation not permitted
FAILED tests/service_mocks/test_telnet_service_mock.py::test_telnet_service_mock_authorized - PermissionError: [Errno 1] Operation not permitted
FAILED tests/service_mocks/test_telnet_service_mock.py::test_telnet_service_mock_add_credentials - PermissionError: [Errno 1] Operation not permitted
FAILED tests/service_mocks/test_telnet_service_mock.py::test_telnet_service_mock_add_banner - PermissionError: [Errno 1] Operation not permitted
FAILED tests/service_mocks/test_udp_service_mock.py::test_udp_service_mock_add_banner - PermissionError: [Errno 1] Operation not permitted
================= 14 failed, 3 deselected, 4 warnings in 0.69s =================</pre>
