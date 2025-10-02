From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] garak: init at 0.13.1
Date: Thu, 02 Oct 2025 19:32:45 +0000
Message-ID: <429835.c3362660835@nixpkgs.nixlore.dev>
In-Reply-To: <429835@nixpkgs.nixlore.dev>
References: <429835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429835#issuecomment-3362660835
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 429835`
Commit: [`62437aec6ee756c78ce853698f07fd6d55f62d5a`](https://github.com/NixOS/nixpkgs/commit/62437aec6ee756c78ce853698f07fd6d55f62d5a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/62437aec6ee756c78ce853698f07fd6d55f62d5a..pull/429835/head))
Merge: [`d0cdefea6ad394f12e6b2de2d93739fc9bc8f92d`](https://github.com/NixOS/nixpkgs/commit/d0cdefea6ad394f12e6b2de2d93739fc9bc8f92d)

Logs: https://github.com/06kellyjac/nixpkgs-review-gha/actions/runs/18203216616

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
<pre>
Traceback (most recent call last):
  File &quot;{{storeDir}}/bin/.garak-wrapped&quot;, line 6, in &lt;module&gt;
    from garak.__main__ import main
  File &quot;{{storeDir}}/lib/python3.13/site-packages/garak/__init__.py&quot;, line 9, in &lt;module&gt;
    from garak import _config
  File &quot;{{storeDir}}/lib/python3.13/site-packages/garak/_config.py&quot;, line 59, in &lt;module&gt;
    class TransientConfig(GarakSubConfig):
    ...&lt;18 lines&gt;...
        cache_dir.mkdir(mode=0o740, parents=True, exist_ok=True)
  File &quot;{{storeDir}}/lib/python3.13/site-packages/garak/_config.py&quot;, line 76, in TransientConfig
    config_dir.mkdir(mode=0o740, parents=True, exist_ok=True)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;{{storeDir}}/lib/python3.13/pathlib/_local.py&quot;, line 726, in mkdir
    self.parent.mkdir(parents=True, exist_ok=True)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;{{storeDir}}/lib/python3.13/pathlib/_local.py&quot;, line 722, in mkdir
    os.mkdir(self, mode)
    ~~~~~~~~^^^^^^^^^^^^
PermissionError: [Errno 13] Permission denied: &#x27;/var/empty/.config&#x27;</pre>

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

---

Error logs: `aarch64-darwin`

garak
<pre>
Traceback (most recent call last):
  File &quot;{{storeDir}}/bin/.garak-wrapped&quot;, line 6, in &lt;module&gt;
    from garak.__main__ import main
  File &quot;{{storeDir}}/lib/python3.13/site-packages/garak/__init__.py&quot;, line 9, in &lt;module&gt;
    from garak import _config
  File &quot;{{storeDir}}/lib/python3.13/site-packages/garak/_config.py&quot;, line 59, in &lt;module&gt;
    class TransientConfig(GarakSubConfig):
    ...&lt;18 lines&gt;...
        cache_dir.mkdir(mode=0o740, parents=True, exist_ok=True)
  File &quot;{{storeDir}}/lib/python3.13/site-packages/garak/_config.py&quot;, line 76, in TransientConfig
    config_dir.mkdir(mode=0o740, parents=True, exist_ok=True)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;{{storeDir}}/lib/python3.13/pathlib/_local.py&quot;, line 726, in mkdir
    self.parent.mkdir(parents=True, exist_ok=True)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;{{storeDir}}/lib/python3.13/pathlib/_local.py&quot;, line 722, in mkdir
    os.mkdir(self, mode)
    ~~~~~~~~^^^^^^^^^^^^
PermissionError: [Errno 13] Permission denied: &#x27;/var/empty/.config&#x27;</pre>
