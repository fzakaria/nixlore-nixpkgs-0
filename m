From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.tensordict: 0.10.0 -> 0.11.0
Date: Wed, 28 Jan 2026 09:56:44 +0000
Message-ID: <484032.c3810230813@nixpkgs.nixlore.dev>
In-Reply-To: <484032@nixpkgs.nixlore.dev>
References: <484032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484032#issuecomment-3810230813
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 484032`
Commit: `fff28b2524429172cd5024cbab6d5df408f6f52a`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.torchrl
- python313Packages.torchrl.dist

  :white_check_mark: 8 packages built:

- python313Packages.pyvers
- python313Packages.pyvers.dist
- python313Packages.tensordict
- python313Packages.tensordict.dist
- python314Packages.pyvers
- python314Packages.pyvers.dist
- python314Packages.tensordict
- python314Packages.tensordict.dist

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- python313Packages.pyvers
- python313Packages.pyvers.dist
- python313Packages.tensordict
- python313Packages.tensordict.dist
- python314Packages.pyvers
- python314Packages.pyvers.dist
- python314Packages.tensordict
- python314Packages.tensordict.dist

---
### `aarch64-darwin`

  :white_check_mark: 8 packages built:

- python313Packages.pyvers
- python313Packages.pyvers.dist
- python313Packages.tensordict
- python313Packages.tensordict.dist
- python314Packages.pyvers
- python314Packages.pyvers.dist
- python314Packages.tensordict
- python314Packages.tensordict.dist

---

Error logs: `x86_64-linux`

python313Packages.torchrl
<pre>Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
running egg_info
creating torchrl.egg-info
writing torchrl.egg-info/PKG-INFO
writing dependency_links to torchrl.egg-info/dependency_links.txt
writing entry points to torchrl.egg-info/entry_points.txt
writing requirements to torchrl.egg-info/requires.txt
writing top-level names to torchrl.egg-info/top_level.txt
writing manifest file &#x27;torchrl.egg-info/SOURCES.txt&#x27;
reading manifest file &#x27;torchrl.egg-info/SOURCES.txt&#x27;
reading manifest template &#x27;MANIFEST.in&#x27;
warning: no files found matching &#x27;torchrl/version.py&#x27;
adding license file &#x27;LICENSE&#x27;
writing manifest file &#x27;torchrl.egg-info/SOURCES.txt&#x27;

ERROR Missing dependencies:
	setuptools_scm</pre>
