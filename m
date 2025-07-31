From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] garak: init at 0.13.1
Date: Thu, 31 Jul 2025 13:02:15 +0000
Message-ID: <429835.c3139894524@nixpkgs.nixlore.dev>
In-Reply-To: <429835@nixpkgs.nixlore.dev>
References: <429835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429835#issuecomment-3139894524
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 429835`

Logs: https://github.com/06kellyjac/nixpkgs-review-gha/actions/runs/16649367201

---
### `x86_64-linux`

  :white_check_mark: 31 packages built:

- garak
- garak.dist
- python312Packages.ecoji
- python312Packages.ecoji.dist
- python312Packages.lorem
- python312Packages.lorem.dist
- python312Packages.mistralai
- python312Packages.mistralai.dist
- python312Packages.nemollm
- python312Packages.nemollm.dist
- python312Packages.nvidia-riva-client
- python312Packages.nvidia-riva-client.dist
- python312Packages.wn
- python312Packages.wn.dist
- python312Packages.zalgolib
- python312Packages.zalgolib.dist
- python313Packages.ecoji
- python313Packages.ecoji.dist
- python313Packages.lorem
- python313Packages.lorem.dist
- python313Packages.mistralai
- python313Packages.mistralai.dist
- python313Packages.nemollm
- python313Packages.nemollm.dist
- python313Packages.nvidia-riva-client
- python313Packages.nvidia-riva-client.dist
- python313Packages.wn
- python313Packages.wn.dist
- python313Packages.zalgolib
- python313Packages.zalgolib.dist
- wordbook

---
### `aarch64-linux`

  :white_check_mark: 31 packages built:

- garak
- garak.dist
- python312Packages.ecoji
- python312Packages.ecoji.dist
- python312Packages.lorem
- python312Packages.lorem.dist
- python312Packages.mistralai
- python312Packages.mistralai.dist
- python312Packages.nemollm
- python312Packages.nemollm.dist
- python312Packages.nvidia-riva-client
- python312Packages.nvidia-riva-client.dist
- python312Packages.wn
- python312Packages.wn.dist
- python312Packages.zalgolib
- python312Packages.zalgolib.dist
- python313Packages.ecoji
- python313Packages.ecoji.dist
- python313Packages.lorem
- python313Packages.lorem.dist
- python313Packages.mistralai
- python313Packages.mistralai.dist
- python313Packages.nemollm
- python313Packages.nemollm.dist
- python313Packages.nvidia-riva-client
- python313Packages.nvidia-riva-client.dist
- python313Packages.wn
- python313Packages.wn.dist
- python313Packages.zalgolib
- python313Packages.zalgolib.dist
- wordbook

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- garak
- garak.dist

  :white_check_mark: 28 packages built:

- python312Packages.ecoji
- python312Packages.ecoji.dist
- python312Packages.lorem
- python312Packages.lorem.dist
- python312Packages.mistralai
- python312Packages.mistralai.dist
- python312Packages.nemollm
- python312Packages.nemollm.dist
- python312Packages.nvidia-riva-client
- python312Packages.nvidia-riva-client.dist
- python312Packages.wn
- python312Packages.wn.dist
- python312Packages.zalgolib
- python312Packages.zalgolib.dist
- python313Packages.ecoji
- python313Packages.ecoji.dist
- python313Packages.lorem
- python313Packages.lorem.dist
- python313Packages.mistralai
- python313Packages.mistralai.dist
- python313Packages.nemollm
- python313Packages.nemollm.dist
- python313Packages.nvidia-riva-client
- python313Packages.nvidia-riva-client.dist
- python313Packages.wn
- python313Packages.wn.dist
- python313Packages.zalgolib
- python313Packages.zalgolib.dist

---

Error logs: `x86_64-darwin`

garak
<pre>                    )

                    if sys.platform == "darwin" and port == 5000:
                        print(
                            "On macOS, try disabling the 'AirPlay Receiver' service"
                            " from System Preferences -> General -> AirDrop & Handoff.",
                            file=sys.stderr,
                        )

>               sys.exit(1)
E               SystemExit: 1

/nix/store/wz7fjxb7lr0yjwrk0b08w678kql8wzim-python3.13-werkzeug-3.1.3/lib/python3.13/site-packages/werkzeug/serving.py:782: SystemExit
---------------------------- Captured stderr setup -----------------------------
Operation not permitted
=========================== short test summary info ============================
ERROR tests/test_config.py::test_agent_is_used_requests - SystemExit: 1
ERROR tests/test_config.py::test_agent_is_used_httpx - SystemExit: 1
ERROR tests/test_config.py::test_agent_is_used_aiohttp - SystemExit: 1
============= 865 passed, 17 skipped, 3 errors in 76.78s (0:01:16) =============</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- garak
- garak.dist

  :white_check_mark: 28 packages built:

- python312Packages.ecoji
- python312Packages.ecoji.dist
- python312Packages.lorem
- python312Packages.lorem.dist
- python312Packages.mistralai
- python312Packages.mistralai.dist
- python312Packages.nemollm
- python312Packages.nemollm.dist
- python312Packages.nvidia-riva-client
- python312Packages.nvidia-riva-client.dist
- python312Packages.wn
- python312Packages.wn.dist
- python312Packages.zalgolib
- python312Packages.zalgolib.dist
- python313Packages.ecoji
- python313Packages.ecoji.dist
- python313Packages.lorem
- python313Packages.lorem.dist
- python313Packages.mistralai
- python313Packages.mistralai.dist
- python313Packages.nemollm
- python313Packages.nemollm.dist
- python313Packages.nvidia-riva-client
- python313Packages.nvidia-riva-client.dist
- python313Packages.wn
- python313Packages.wn.dist
- python313Packages.zalgolib
- python313Packages.zalgolib.dist
