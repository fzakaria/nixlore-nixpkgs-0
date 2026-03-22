From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.escapism: fix build, enable tests, cleanup
Date: Sun, 22 Mar 2026 09:12:27 +0000
Message-ID: <501757.c4105861615@nixpkgs.nixlore.dev>
In-Reply-To: <501757@nixpkgs.nixlore.dev>
References: <501757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501757#issuecomment-4105861615
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failures are unrelated.

## `nixpkgs-review` result for [#501757](https://github.com/NixOS/nixpkgs/pull/501757)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 501757`
Commit: [`b1dc13c3ead1d65adf322ab5e3fbf38712d6fde2`](https://github.com/NixOS/nixpkgs/commit/b1dc13c3ead1d65adf322ab5e3fbf38712d6fde2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b1dc13c3ead1d65adf322ab5e3fbf38712d6fde2..pull/501757/head))
Merge: [`ff0ce5185ac196fbe9f0c63161d05aed0744da80`](https://github.com/NixOS/nixpkgs/commit/ff0ce5185ac196fbe9f0c63161d05aed0744da80)

Logs: https://github.com/thunze/nixpkgs-review-gha/actions/runs/23399795960

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.jupyter-repo2docker
- python313Packages.jupyter-repo2docker.dist
- python314Packages.jupyter-repo2docker
- python314Packages.jupyter-repo2docker.dist

  :white_check_mark: 8 packages built:

- python313Packages.dockerspawner
- python313Packages.dockerspawner.dist
- python313Packages.escapism
- python313Packages.escapism.dist
- python314Packages.dockerspawner
- python314Packages.dockerspawner.dist
- python314Packages.escapism
- python314Packages.escapism.dist

---

Error logs: `x86_64-linux`

python313Packages.jupyter-repo2docker
<pre>Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
running egg_info
creating jupyter_repo2docker.egg-info
writing jupyter_repo2docker.egg-info/PKG-INFO
writing dependency_links to jupyter_repo2docker.egg-info/dependency_links.txt
writing entry points to jupyter_repo2docker.egg-info/entry_points.txt
writing requirements to jupyter_repo2docker.egg-info/requires.txt
writing top-level names to jupyter_repo2docker.egg-info/top_level.txt
writing manifest file &#x27;jupyter_repo2docker.egg-info/SOURCES.txt&#x27;
reading manifest file &#x27;jupyter_repo2docker.egg-info/SOURCES.txt&#x27;
adding license file &#x27;LICENSE&#x27;
writing manifest file &#x27;jupyter_repo2docker.egg-info/SOURCES.txt&#x27;

ERROR Missing dependencies:
	setuptools-scm</pre>

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python313Packages.jupyter-repo2docker
- python313Packages.jupyter-repo2docker.dist
- python314Packages.jupyter-repo2docker
- python314Packages.jupyter-repo2docker.dist

  :white_check_mark: 8 packages built:

- python313Packages.dockerspawner
- python313Packages.dockerspawner.dist
- python313Packages.escapism
- python313Packages.escapism.dist
- python314Packages.dockerspawner
- python314Packages.dockerspawner.dist
- python314Packages.escapism
- python314Packages.escapism.dist

---

Error logs: `aarch64-linux`

python313Packages.jupyter-repo2docker
<pre>Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
running egg_info
creating jupyter_repo2docker.egg-info
writing jupyter_repo2docker.egg-info/PKG-INFO
writing dependency_links to jupyter_repo2docker.egg-info/dependency_links.txt
writing entry points to jupyter_repo2docker.egg-info/entry_points.txt
writing requirements to jupyter_repo2docker.egg-info/requires.txt
writing top-level names to jupyter_repo2docker.egg-info/top_level.txt
writing manifest file &#x27;jupyter_repo2docker.egg-info/SOURCES.txt&#x27;
reading manifest file &#x27;jupyter_repo2docker.egg-info/SOURCES.txt&#x27;
adding license file &#x27;LICENSE&#x27;
writing manifest file &#x27;jupyter_repo2docker.egg-info/SOURCES.txt&#x27;

ERROR Missing dependencies:
	setuptools-scm</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.jupyter-repo2docker
- python313Packages.jupyter-repo2docker.dist
- python314Packages.jupyter-repo2docker
- python314Packages.jupyter-repo2docker.dist

  :white_check_mark: 4 packages built:

- python313Packages.escapism
- python313Packages.escapism.dist
- python314Packages.escapism
- python314Packages.escapism.dist

---

Error logs: `x86_64-darwin`

python313Packages.jupyter-repo2docker
<pre>Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
running egg_info
creating jupyter_repo2docker.egg-info
writing jupyter_repo2docker.egg-info/PKG-INFO
writing dependency_links to jupyter_repo2docker.egg-info/dependency_links.txt
writing entry points to jupyter_repo2docker.egg-info/entry_points.txt
writing requirements to jupyter_repo2docker.egg-info/requires.txt
writing top-level names to jupyter_repo2docker.egg-info/top_level.txt
writing manifest file &#x27;jupyter_repo2docker.egg-info/SOURCES.txt&#x27;
reading manifest file &#x27;jupyter_repo2docker.egg-info/SOURCES.txt&#x27;
adding license file &#x27;LICENSE&#x27;
writing manifest file &#x27;jupyter_repo2docker.egg-info/SOURCES.txt&#x27;

ERROR Missing dependencies:
	setuptools-scm</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.jupyter-repo2docker
- python313Packages.jupyter-repo2docker.dist
- python314Packages.jupyter-repo2docker
- python314Packages.jupyter-repo2docker.dist

  :white_check_mark: 4 packages built:

- python313Packages.escapism
- python313Packages.escapism.dist
- python314Packages.escapism
- python314Packages.escapism.dist

---

Error logs: `aarch64-darwin`

python313Packages.jupyter-repo2docker
<pre>Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
running egg_info
creating jupyter_repo2docker.egg-info
writing jupyter_repo2docker.egg-info/PKG-INFO
writing dependency_links to jupyter_repo2docker.egg-info/dependency_links.txt
writing entry points to jupyter_repo2docker.egg-info/entry_points.txt
writing requirements to jupyter_repo2docker.egg-info/requires.txt
writing top-level names to jupyter_repo2docker.egg-info/top_level.txt
writing manifest file &#x27;jupyter_repo2docker.egg-info/SOURCES.txt&#x27;
reading manifest file &#x27;jupyter_repo2docker.egg-info/SOURCES.txt&#x27;
adding license file &#x27;LICENSE&#x27;
writing manifest file &#x27;jupyter_repo2docker.egg-info/SOURCES.txt&#x27;

ERROR Missing dependencies:
	setuptools-scm</pre>
