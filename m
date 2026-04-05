From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pot: 0.9.6.post1 -> 0.9.7-unstable-2026-03-05
Date: Sun, 05 Apr 2026 18:10:02 +0000
Message-ID: <505762.c4189292104@nixpkgs.nixlore.dev>
In-Reply-To: <505762@nixpkgs.nixlore.dev>
References: <505762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505762#issuecomment-4189292104
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 505762`
Commit: `c12b9e0c2dbe24a6849b3248c731a7b5f094d79d`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.energyflow
- python313Packages.energyflow.dist

  :white_check_mark: 4 packages built:

- python313Packages.pot
- python313Packages.pot.dist
- python314Packages.pot
- python314Packages.pot.dist

---

Error logs: `x86_64-linux`

python313Packages.energyflow
<pre>FAILED tests/test_emd.py::test_emde[pot-1-2-2] - NameError: name &#x27;_distance_wrap&#x27; is not defined
FAILED tests/test_emd.py::test_emde[pot-5-0.7071067811865476-0.5] - NameError: name &#x27;_distance_wrap&#x27; is not defined
FAILED tests/test_emd.py::test_emde[pot-5-0.7071067811865476-1] - NameError: name &#x27;_distance_wrap&#x27; is not defined
FAILED tests/test_emd.py::test_emde[pot-5-0.7071067811865476-2] - NameError: name &#x27;_distance_wrap&#x27; is not defined
FAILED tests/test_emd.py::test_emde[pot-5-1.0-0.5] - NameError: name &#x27;_distance_wrap&#x27; is not defined
FAILED tests/test_emd.py::test_emde[pot-5-1.0-1] - NameError: name &#x27;_distance_wrap&#x27; is not defined
FAILED tests/test_emd.py::test_emde[pot-5-1.0-2] - NameError: name &#x27;_distance_wrap&#x27; is not defined
FAILED tests/test_emd.py::test_emde[pot-5-2-0.5] - NameError: name &#x27;_distance_wrap&#x27; is not defined
FAILED tests/test_emd.py::test_emde[pot-5-2-1] - NameError: name &#x27;_distance_wrap&#x27; is not defined
FAILED tests/test_emd.py::test_emde[pot-5-2-2] - NameError: name &#x27;_distance_wrap&#x27; is not defined
FAILED tests/test_emd.py::test_emde[pot-25-0.7071067811865476-0.5] - NameError: name &#x27;_distance_wrap&#x27; is not defined
FAILED tests/test_emd.py::test_emde[pot-25-0.7071067811865476-1] - NameError: name &#x27;_distance_wrap&#x27; is not defined
FAILED tests/test_emd.py::test_emde[pot-25-0.7071067811865476-2] - NameError: name &#x27;_distance_wrap&#x27; is not defined
FAILED tests/test_emd.py::test_emde[pot-25-1.0-0.5] - NameError: name &#x27;_distance_wrap&#x27; is not defined
FAILED tests/test_emd.py::test_emde[pot-25-1.0-1] - NameError: name &#x27;_distance_wrap&#x27; is not defined
FAILED tests/test_emd.py::test_emde[pot-25-1.0-2] - NameError: name &#x27;_distance_wrap&#x27; is not defined
FAILED tests/test_emd.py::test_emde[pot-25-2-0.5] - NameError: name &#x27;_distance_wrap&#x27; is not defined
FAILED tests/test_emd.py::test_emde[pot-25-2-1] - NameError: name &#x27;_distance_wrap&#x27; is not defined
FAILED tests/test_emd.py::test_emde[pot-25-2-2] - NameError: name &#x27;_distance_wrap&#x27; is not defined
= 63 failed, 1708 passed, 253 skipped, 720 deselected, 16 xfailed, 16 xpassed, 7732 warnings in 350.13s (0:05:50) =</pre>
