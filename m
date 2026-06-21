From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.lerobot: unbreak tests on darwin
Date: Sun, 21 Jun 2026 14:38:54 +0000
Message-ID: <533703.c4762308063@nixpkgs.nixlore.dev>
In-Reply-To: <533703@nixpkgs.nixlore.dev>
References: <533703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533703#issuecomment-4762308063
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `sandbox` disabled, I still have the following failure:
```
=========================== short test summary info ============================
FAILED tests/rl/test_queue.py::test_get_last_item_multiple_items_with_torch_queue - AssertionError: assert 'second' == 'last'

  - last
  + second
= 1 failed, 1251 passed, 176 skipped, 155 deselected, 24 warnings in 122.11s (0:02:02) =
```
