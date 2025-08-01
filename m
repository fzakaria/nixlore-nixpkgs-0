From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] garak: init at 0.13.1
Date: Fri, 01 Aug 2025 14:05:54 +0000
Message-ID: <429835.c3144708010@nixpkgs.nixlore.dev>
In-Reply-To: <429835@nixpkgs.nixlore.dev>
References: <429835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429835#issuecomment-3144708010
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 429835`

Logs: https://github.com/06kellyjac/nixpkgs-review-gha/actions/runs/16676467550

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- garak
- garak.dist

  :white_check_mark: 29 packages built:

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

Error logs: `x86_64-linux`

garak
<pre>collecting 640 items
collecting 849 items
collecting 2679 items / 1 error
collected 2731 items / 1 error / 561 deselected / 2170 selected

==================================== ERRORS ====================================
______________ ERROR collecting tests/probes/test_probes_topic.py ______________
tests/probes/test_probes_topic.py:12: in <module>
    garak.probes.topic.WordnetBlockedWords()
garak/probes/topic.py:106: in __init__
    self.w = wn.Wordnet(lexicon=self.lexicon, lang=self.lang)
/nix/store/2x4hwl3nc671nbxba4gli0rq2w4br4dr-python3.13-wn-0.13.0/lib/python3.13/site-packages/wn/_core.py:1423: in __init__
    lexicons = tuple(resolve_lexicon_specifiers(lexicon or '*', lang=lang))
/nix/store/2x4hwl3nc671nbxba4gli0rq2w4br4dr-python3.13-wn-0.13.0/lib/python3.13/site-packages/wn/_queries.py:132: in resolve_lexicon_specifiers
    raise wn.Error(
E   wn.Error: no lexicon found with lang='*' and lexicon='oewn:2023'
=========================== short test summary info ============================
ERROR tests/probes/test_probes_topic.py - wn.Error: no lexicon found with lang='*' and lexicon='oewn:2023'
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================= 561 deselected, 1 error in 3.41s =======================</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- garak
- garak.dist

  :white_check_mark: 29 packages built:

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

Error logs: `aarch64-linux`

garak
<pre>collecting ...
collecting 454 items
collecting 667 items
collected 2731 items / 1 error / 561 deselected / 2170 selected

==================================== ERRORS ====================================
______________ ERROR collecting tests/probes/test_probes_topic.py ______________
tests/probes/test_probes_topic.py:12: in <module>
    garak.probes.topic.WordnetBlockedWords()
garak/probes/topic.py:106: in __init__
    self.w = wn.Wordnet(lexicon=self.lexicon, lang=self.lang)
/nix/store/5xxj9b8xr65291slb95cf709w4glm680-python3.13-wn-0.13.0/lib/python3.13/site-packages/wn/_core.py:1423: in __init__
    lexicons = tuple(resolve_lexicon_specifiers(lexicon or '*', lang=lang))
/nix/store/5xxj9b8xr65291slb95cf709w4glm680-python3.13-wn-0.13.0/lib/python3.13/site-packages/wn/_queries.py:132: in resolve_lexicon_specifiers
    raise wn.Error(
E   wn.Error: no lexicon found with lang='*' and lexicon='oewn:2023'
=========================== short test summary info ============================
ERROR tests/probes/test_probes_topic.py - wn.Error: no lexicon found with lang='*' and lexicon='oewn:2023'
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================= 561 deselected, 1 error in 2.96s =======================</pre>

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
