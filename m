From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyportainer: init at 1.0.1
Date: Tue, 30 Sep 2025 11:02:33 +0000
Message-ID: <447151.c3351392794@nixpkgs.nixlore.dev>
In-Reply-To: <447151@nixpkgs.nixlore.dev>
References: <447151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447151#issuecomment-3351392794
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 447151`

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/18127585953

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.pyportainer
- python312Packages.pyportainer.dist
- python313Packages.pyportainer
- python313Packages.pyportainer.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.pyportainer
- python312Packages.pyportainer.dist
- python313Packages.pyportainer
- python313Packages.pyportainer.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.pyportainer
- python312Packages.pyportainer.dist
- python313Packages.pyportainer
- python313Packages.pyportainer.dist

---

Error logs: `x86_64-darwin`

python312Packages.pyportainer
<pre>
/nix/store/kr0aas9x8yc7m0cb283hlinfn5wdlkbr-python3.12-aiohttp-3.12.15/lib/python3.12/site-packages/aiohttp/test_utils.py:95: PermissionError
=========================== short test summary info ============================
ERROR tests/test_models.py::test_portainer_endpoints - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_models.py::test_portainer_containers - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_models.py::test_portainer_container_inspect - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_portainer.py::test_json_request - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_portainer.py::test_internal_session - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_portainer.py::test_timeout - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_portainer.py::test_content_type - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_portainer.py::test_response_status[401-PortainerAuthenticationError] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_portainer.py::test_response_status[404-PortainerNotFoundError] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_portainer.py::test_response_status[500-PortainerConnectionError] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_portainer.py::test_start_container - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_portainer.py::test_stop_container - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_portainer.py::test_restart_container - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_portainer.py::test_pause_container - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_portainer.py::test_unpause_container - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_portainer.py::test_kill_container - PermissionError: [Errno 1] Operation not permitted
========================= 1 passed, 16 errors in 1.67s =========================</pre>

python313Packages.pyportainer
<pre>
/nix/store/jiir5i5q99gs98bpkfn96k91b9k4ah1z-python3.13-aiohttp-3.12.15/lib/python3.13/site-packages/aiohttp/test_utils.py:95: PermissionError
=========================== short test summary info ============================
ERROR tests/test_models.py::test_portainer_endpoints - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_models.py::test_portainer_containers - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_models.py::test_portainer_container_inspect - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_portainer.py::test_json_request - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_portainer.py::test_internal_session - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_portainer.py::test_timeout - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_portainer.py::test_content_type - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_portainer.py::test_response_status[401-PortainerAuthenticationError] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_portainer.py::test_response_status[404-PortainerNotFoundError] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_portainer.py::test_response_status[500-PortainerConnectionError] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_portainer.py::test_start_container - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_portainer.py::test_stop_container - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_portainer.py::test_restart_container - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_portainer.py::test_pause_container - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_portainer.py::test_unpause_container - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_portainer.py::test_kill_container - PermissionError: [Errno 1] Operation not permitted
========================= 1 passed, 16 errors in 1.47s =========================</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.pyportainer
- python312Packages.pyportainer.dist
- python313Packages.pyportainer
- python313Packages.pyportainer.dist

---

Error logs: `aarch64-darwin`

python312Packages.pyportainer
<pre>
/nix/store/8y9bcwcbiw3vrq9vs6zqlgzrlrlzzznl-python3.12-aiohttp-3.12.15/lib/python3.12/site-packages/aiohttp/test_utils.py:95: PermissionError
=========================== short test summary info ============================
ERROR tests/test_models.py::test_portainer_endpoints - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_models.py::test_portainer_containers - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_models.py::test_portainer_container_inspect - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_portainer.py::test_json_request - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_portainer.py::test_internal_session - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_portainer.py::test_timeout - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_portainer.py::test_content_type - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_portainer.py::test_response_status[401-PortainerAuthenticationError] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_portainer.py::test_response_status[404-PortainerNotFoundError] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_portainer.py::test_response_status[500-PortainerConnectionError] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_portainer.py::test_start_container - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_portainer.py::test_stop_container - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_portainer.py::test_restart_container - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_portainer.py::test_pause_container - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_portainer.py::test_unpause_container - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_portainer.py::test_kill_container - PermissionError: [Errno 1] Operation not permitted
========================= 1 passed, 16 errors in 0.99s =========================</pre>

python313Packages.pyportainer
<pre>
/nix/store/3808cllgwiy1c8gfy76z8fdsn0i8xpaa-python3.13-aiohttp-3.12.15/lib/python3.13/site-packages/aiohttp/test_utils.py:95: PermissionError
=========================== short test summary info ============================
ERROR tests/test_models.py::test_portainer_endpoints - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_models.py::test_portainer_containers - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_models.py::test_portainer_container_inspect - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_portainer.py::test_json_request - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_portainer.py::test_internal_session - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_portainer.py::test_timeout - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_portainer.py::test_content_type - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_portainer.py::test_response_status[401-PortainerAuthenticationError] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_portainer.py::test_response_status[404-PortainerNotFoundError] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_portainer.py::test_response_status[500-PortainerConnectionError] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_portainer.py::test_start_container - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_portainer.py::test_stop_container - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_portainer.py::test_restart_container - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_portainer.py::test_pause_container - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_portainer.py::test_unpause_container - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_portainer.py::test_kill_container - PermissionError: [Errno 1] Operation not permitted
========================= 1 passed, 16 errors in 1.02s =========================</pre>
