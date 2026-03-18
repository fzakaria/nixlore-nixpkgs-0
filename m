From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] routersploit, python3Packages.threat9-test-bed: fixes
Date: Wed, 18 Mar 2026 22:58:34 +0000
Message-ID: <499454.c4086117131@nixpkgs.nixlore.dev>
In-Reply-To: <499454@nixpkgs.nixlore.dev>
References: <499454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499454#issuecomment-4086117131
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 499454`
Commit: [`38e920e0d5663b6512f2b4da1ddb2488ef9a071e`](https://github.com/NixOS/nixpkgs/commit/38e920e0d5663b6512f2b4da1ddb2488ef9a071e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/38e920e0d5663b6512f2b4da1ddb2488ef9a071e..pull/499454/head))
Merge: [`0bba136a5e9847f572816a69f76bfc504f60201f`](https://github.com/NixOS/nixpkgs/commit/0bba136a5e9847f572816a69f76bfc504f60201f)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23270958852

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-499454-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/nx7p29hqbip6ifbr1k95xl2i9qwsgb6h-python3.13-threat9-test-bed-0.6.0 \
  /nix/store/v2fdhv56m2f7pvkmb29zkk6wbivq281z-python3.13-threat9-test-bed-0.6.0-dist \
  /nix/store/zy3y1ha85ln32pjz3nsffijrq4zx5s9d-python3.14-threat9-test-bed-0.6.0 \
  /nix/store/fyarxmrlx2fys9sszx4d6pn5lls1s0ip-python3.14-threat9-test-bed-0.6.0-dist \
  /nix/store/kk6ka3kifbyglwaxjjk3539ix20zavx7-routersploit-3.4.7 \
  /nix/store/gxh81bkcapxrlqs8xczpmhwlv8zmjdag-routersploit-3.4.7-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-499454-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/qcqg74qlrngsrp6jdh6m9avjqin02xx9-python3.13-threat9-test-bed-0.6.0 \
  /nix/store/bh4xvrz8v853ffcf6jb0nkp4fn3rpj0z-python3.13-threat9-test-bed-0.6.0-dist \
  /nix/store/w2akb281yaqpglc1l346z20p39wj1az3-python3.14-threat9-test-bed-0.6.0 \
  /nix/store/2z3pdm172kjg32s00gymlrlfnjd2gsyi-python3.14-threat9-test-bed-0.6.0-dist \
  /nix/store/pz0kj8s7yvf0dc7ca1plzwc2jmpfrbf4-routersploit-3.4.7 \
  /nix/store/5n0gw741msy0imsr6qysajnyyqwr4b3j-routersploit-3.4.7-dist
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
<pre>  /nix/build/nix-5366-843488705/source/tests/service_mocks/test_telnet_service_mock.py:1: DeprecationWarning: telnetlib was removed in Python 3.13. Please be aware that you are currently NOT using standard &#x27;telnetlib&#x27;, but instead a separately installed &#x27;standard-telnetlib&#x27;.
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
================= 14 failed, 3 deselected, 4 warnings in 5.24s =================</pre>

python314Packages.threat9-test-bed
<pre>  /nix/build/nix-5366-843488706/source/tests/service_mocks/test_telnet_service_mock.py:1: DeprecationWarning: telnetlib was removed in Python 3.13. Please be aware that you are currently NOT using standard &#x27;telnetlib&#x27;, but instead a separately installed &#x27;standard-telnetlib&#x27;.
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
================= 14 failed, 3 deselected, 4 warnings in 4.97s =================</pre>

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
<pre>  /nix/build/nix-13837-3202601370/source/tests/service_mocks/test_telnet_service_mock.py:1: DeprecationWarning: telnetlib was removed in Python 3.13. Please be aware that you are currently NOT using standard &#x27;telnetlib&#x27;, but instead a separately installed &#x27;standard-telnetlib&#x27;.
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
================= 14 failed, 3 deselected, 4 warnings in 1.33s =================</pre>

python314Packages.threat9-test-bed
<pre>  /nix/build/nix-13837-3202601371/source/tests/service_mocks/test_telnet_service_mock.py:1: DeprecationWarning: telnetlib was removed in Python 3.13. Please be aware that you are currently NOT using standard &#x27;telnetlib&#x27;, but instead a separately installed &#x27;standard-telnetlib&#x27;.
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
================= 14 failed, 3 deselected, 4 warnings in 0.58s =================</pre>
