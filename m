From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.asyncua: unpin pytest-asyncio, refactor
Date: Thu, 25 Sep 2025 08:21:54 +0000
Message-ID: <444932.c3332784599@nixpkgs.nixlore.dev>
In-Reply-To: <444932@nixpkgs.nixlore.dev>
References: <444932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444932#issuecomment-3332784599
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am able to build this now on x86_64-linux 👍

Thanks for testing! I'm still trying to figure out the tests on Python 3.12 and darwin, unfortunately the logs cut off the last time I tried to build on darwin:

## `nixpkgs-review` result for [#444932](https://github.com/NixOS/nixpkgs/pull/444932)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 444932`
Commit: [`68afbc6d8c4f249d490b626fc74f998183d7dade`](https://github.com/NixOS/nixpkgs/commit/68afbc6d8c4f249d490b626fc74f998183d7dade) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/68afbc6d8c4f249d490b626fc74f998183d7dade..pull/444932/head))
Merge: [`a789450a2fd61eab05db51f7ddea8ff6314d4b9d`](https://github.com/NixOS/nixpkgs/commit/a789450a2fd61eab05db51f7ddea8ff6314d4b9d)

Logs: https://github.com/thunze/nixpkgs-review-gha/actions/runs/17986817199

---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- opcua-client-gui
- opcua-client-gui.dist
- python312Packages.asyncua
- python312Packages.asyncua.dist
- python312Packages.opcua-widgets
- python312Packages.opcua-widgets.dist
- python313Packages.asyncua
- python313Packages.asyncua.dist
- python313Packages.opcua-widgets
- python313Packages.opcua-widgets.dist

---
### `aarch64-linux`

  :white_check_mark: 10 packages built:

- opcua-client-gui
- opcua-client-gui.dist
- python312Packages.asyncua
- python312Packages.asyncua.dist
- python312Packages.opcua-widgets
- python312Packages.opcua-widgets.dist
- python313Packages.asyncua
- python313Packages.asyncua.dist
- python313Packages.opcua-widgets
- python313Packages.opcua-widgets.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 6 packages failed to build:

- opcua-client-gui
- opcua-client-gui.dist
- python312Packages.asyncua
- python312Packages.asyncua.dist
- python312Packages.opcua-widgets
- python312Packages.opcua-widgets.dist

  :white_check_mark: 4 packages built:

- python313Packages.asyncua
- python313Packages.asyncua.dist
- python313Packages.opcua-widgets
- python313Packages.opcua-widgets.dist

---

Error logs: `x86_64-darwin`

python312Packages.asyncua
<pre>tests/test_custom_structures.py .....s...............s...                [ 39%]
tests/test_gen_certificates.py ....                                      [ 39%]
tests/test_ha_client.py .....F..........                                 [ 42%]
tests/test_history.py ........................                           [ 45%]
tests/test_history_events.py ..................                          [ 48%]
tests/test_history_limits.py ......                                      [ 49%]
tests/test_permissions.py ......                                         [ 50%]
tests/test_relative_path.py ...                                          [ 50%]
tests/test_server.py ................................................... [ 58%]
                                                                         [ 58%]
tests/test_standard_address_space.py s                                   [ 58%]
tests/test_subscriptions.py ............................................ [ 65%]
.......................................                                  [ 71%]
tests/test_tools.py ..                                                   [ 72%]
tests/test_truststore.py ......                                          [ 72%]
tests/test_uaerrors.py ...                                               [ 73%]
tests/test_uautils.py .                                                  [ 73%]
tests/test_unit.py ..................................................... [ 81%]
................                                                         [ 84%]
tests/test_xml.py ....................................................</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 6 packages failed to build:

- opcua-client-gui
- opcua-client-gui.dist
- python312Packages.asyncua
- python312Packages.asyncua.dist
- python312Packages.opcua-widgets
- python312Packages.opcua-widgets.dist

  :white_check_mark: 4 packages built:

- python313Packages.asyncua
- python313Packages.asyncua.dist
- python313Packages.opcua-widgets
- python313Packages.opcua-widgets.dist

---

Error logs: `aarch64-darwin`

python312Packages.asyncua
<pre>tests/test_custom_structures.py .....s...............s...                [ 39%]
tests/test_gen_certificates.py ....                                      [ 39%]
tests/test_ha_client.py ................                                 [ 42%]
tests/test_history.py ........................                           [ 45%]
tests/test_history_events.py ..................                          [ 48%]
tests/test_history_limits.py ......                                      [ 49%]
tests/test_permissions.py ......                                         [ 50%]
tests/test_relative_path.py ...                                          [ 50%]
tests/test_server.py ................................................... [ 58%]
                                                                         [ 58%]
tests/test_standard_address_space.py s                                   [ 58%]
tests/test_subscriptions.py ............................................ [ 65%]
.......................................                                  [ 71%]
tests/test_tools.py ..                                                   [ 72%]
tests/test_truststore.py ......                                          [ 72%]
tests/test_uaerrors.py ...                                               [ 73%]
tests/test_uautils.py .                                                  [ 73%]
tests/test_unit.py ..................................................... [ 81%]
................                                                         [ 84%]
tests/test_xml.py ....................................................</pre>
