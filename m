From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pythonkuma: 0.5.1 -> 0.5.2
Date: Mon, 03 Aug 2026 15:16:09 +0000
Message-ID: <548775.c5168249400@nixpkgs.nixlore.dev>
In-Reply-To: <548775@nixpkgs.nixlore.dev>
References: <548775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548775#issuecomment-5168249400
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 548775`
Commit: `1b356e218b4414eb941b8c92e04a4f4cc56d43e6`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.uptime_kuma

  :white_check_mark: 2 packages built:

- python313Packages.pythonkuma
- python314Packages.pythonkuma

---

tests.home-assistant-components.uptime_kuma
<pre>
-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
1 snapshot failed. 19 snapshots passed. 55 snapshots unused.

Re-run pytest with --snapshot-update to delete unused snapshots.
=========================== short test summary info ============================
FAILED tests/components/uptime_kuma/test_sensor.py::test_setup - AssertionError: assert [+ received] == [- snapshot]
    EntityRegistryEntrySnapshot({
       ...
          &#x27;system_service&#x27;,
  +       &#x27;pm2&#x27;,
          &#x27;real_browser&#x27;,
          ...
          &#x27;mqtt&#x27;,
  +       &#x27;ntp&#x27;,
          &#x27;rabbit_mq&#x27;,
       ...
    })
=================== 1 failed, 37 passed, 2 warnings in 2.16s ===================</pre>
