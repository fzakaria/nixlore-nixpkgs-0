From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.livekit-api: 1.0.12 -> 1.0.6
Date: Tue, 30 Sep 2025 12:56:09 +0000
Message-ID: <440580.c3351976467@nixpkgs.nixlore.dev>
In-Reply-To: <440580@nixpkgs.nixlore.dev>
References: <440580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440580#issuecomment-3351976467
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 440580`
Commit: `89b35900020923dd658abcf20513d633e64c4659`

---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- lasuite-meet
- lasuite-meet.dist
- python312Packages.livekit-api
- python312Packages.livekit-api.dist
- python313Packages.livekit-api
- python313Packages.livekit-api.dist

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- lasuite-meet
- lasuite-meet.dist
- python312Packages.livekit-api
- python312Packages.livekit-api.dist
- python313Packages.livekit-api
- python313Packages.livekit-api.dist

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- lasuite-meet
- lasuite-meet.dist

  :white_check_mark: 4 packages built:

- python312Packages.livekit-api
- python312Packages.livekit-api.dist
- python313Packages.livekit-api
- python313Packages.livekit-api.dist

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- lasuite-meet
- lasuite-meet.dist

  :white_check_mark: 4 packages built:

- python312Packages.livekit-api
- python312Packages.livekit-api.dist
- python313Packages.livekit-api
- python313Packages.livekit-api.dist

---

Error logs: `x86_64-darwin`

lasuite-meet
<pre>    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 919, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 879, in _load_backward_compatible
  File &quot;/nix/store/fg2z232qm5kpwww9s2hg6ayh7i7qpkbj-python3.13-django-configurations-2.5.1/lib/python3.13/site-packages/configurations/importer.py&quot;, line 152, in load_module
    self.spec.loader.exec_module(mod)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1026, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/private/tmp/nix-build-lasuite-meet-0.1.36.drv-0/source/src/backend/meet/settings.py&quot;, line 801, in &lt;module&gt;
    class Production(Base):
    ...&lt;61 lines&gt;...
        }
  File &quot;/private/tmp/nix-build-lasuite-meet-0.1.36.drv-0/source/src/backend/meet/settings.py&quot;, line 813, in Production
    gethostbyname(gethostname()),
    ~~~~~~~~~~~~~^^^^^^^^^^^^^^^
socket.gaierror: [Errno 8] nodename nor servname provided, or not known</pre>

---

Error logs: `aarch64-darwin`

lasuite-meet
<pre>    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 919, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 879, in _load_backward_compatible
  File &quot;/nix/store/61afh0p6vdav01n8p6f9jj48xd4wnkgf-python3.13-django-configurations-2.5.1/lib/python3.13/site-packages/configurations/importer.py&quot;, line 152, in load_module
    self.spec.loader.exec_module(mod)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1026, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/private/tmp/nix-build-lasuite-meet-0.1.36.drv-0/source/src/backend/meet/settings.py&quot;, line 801, in &lt;module&gt;
    class Production(Base):
    ...&lt;61 lines&gt;...
        }
  File &quot;/private/tmp/nix-build-lasuite-meet-0.1.36.drv-0/source/src/backend/meet/settings.py&quot;, line 813, in Production
    gethostbyname(gethostname()),
    ~~~~~~~~~~~~~^^^^^^^^^^^^^^^
socket.gaierror: [Errno 8] nodename nor servname provided, or not known</pre>
