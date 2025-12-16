From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] python3Packages.aiomysql: 0.2.0 -> 0.3.2
Date: Tue, 16 Dec 2025 02:03:21 +0000
Message-ID: <461509.c3658380112@nixpkgs.nixlore.dev>
In-Reply-To: <461509@nixpkgs.nixlore.dev>
References: <461509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461509#issuecomment-3658380112
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 461509`
Commit: [`0494240fdb8fd2fdc780a039389f1203ad5d109c`](https://github.com/NixOS/nixpkgs/commit/0494240fdb8fd2fdc780a039389f1203ad5d109c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0494240fdb8fd2fdc780a039389f1203ad5d109c..pull/461509/head))
Merge: [`60cddcaf7d85b8fcae0bfff8d3674f184b5e85a0`](https://github.com/NixOS/nixpkgs/commit/60cddcaf7d85b8fcae0bfff8d3674f184b5e85a0)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20253839896

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- python312Packages.aiomysql
- python312Packages.aiomysql.dist
- python312Packages.orm
- python312Packages.orm.dist
- python313Packages.aiomysql
- python313Packages.aiomysql.dist
- python313Packages.orm
- python313Packages.orm.dist

---

Error logs: `x86_64-linux`

python312Packages.aiomysql
<pre>Executing pypaBuildPhase
Setting SETUPTOOLS_SCM_PRETEND_VERSION to 0.3.2
Including all tracked files automatically
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
running egg_info
creating aiomysql.egg-info
writing aiomysql.egg-info/PKG-INFO
writing dependency_links to aiomysql.egg-info/dependency_links.txt
writing requirements to aiomysql.egg-info/requires.txt
writing top-level names to aiomysql.egg-info/top_level.txt
writing manifest file &#x27;aiomysql.egg-info/SOURCES.txt&#x27;
WARNING setuptools_scm._file_finders.git git archive detected - fallback to listing all files
reading manifest template &#x27;MANIFEST.in&#x27;
adding license file &#x27;LICENSE&#x27;
writing manifest file &#x27;aiomysql.egg-info/SOURCES.txt&#x27;

ERROR Missing dependencies:
	setuptools&gt;=80</pre>

---
### `aarch64-linux`

  :x: 8 packages failed to build:

- python312Packages.aiomysql
- python312Packages.aiomysql.dist
- python312Packages.orm
- python312Packages.orm.dist
- python313Packages.aiomysql
- python313Packages.aiomysql.dist
- python313Packages.orm
- python313Packages.orm.dist

---

Error logs: `aarch64-linux`

python312Packages.aiomysql
<pre>Executing pypaBuildPhase
Setting SETUPTOOLS_SCM_PRETEND_VERSION to 0.3.2
Including all tracked files automatically
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
running egg_info
creating aiomysql.egg-info
writing aiomysql.egg-info/PKG-INFO
writing dependency_links to aiomysql.egg-info/dependency_links.txt
writing requirements to aiomysql.egg-info/requires.txt
writing top-level names to aiomysql.egg-info/top_level.txt
writing manifest file &#x27;aiomysql.egg-info/SOURCES.txt&#x27;
WARNING setuptools_scm._file_finders.git git archive detected - fallback to listing all files
reading manifest template &#x27;MANIFEST.in&#x27;
adding license file &#x27;LICENSE&#x27;
writing manifest file &#x27;aiomysql.egg-info/SOURCES.txt&#x27;

ERROR Missing dependencies:
	setuptools&gt;=80</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 8 packages failed to build:

- python312Packages.aiomysql
- python312Packages.aiomysql.dist
- python312Packages.orm
- python312Packages.orm.dist
- python313Packages.aiomysql
- python313Packages.aiomysql.dist
- python313Packages.orm
- python313Packages.orm.dist

---

Error logs: `x86_64-darwin`

python312Packages.aiomysql
<pre>Executing pypaBuildPhase
Setting SETUPTOOLS_SCM_PRETEND_VERSION to 0.3.2
Including all tracked files automatically
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
running egg_info
creating aiomysql.egg-info
writing aiomysql.egg-info/PKG-INFO
writing dependency_links to aiomysql.egg-info/dependency_links.txt
writing requirements to aiomysql.egg-info/requires.txt
writing top-level names to aiomysql.egg-info/top_level.txt
writing manifest file &#x27;aiomysql.egg-info/SOURCES.txt&#x27;
WARNING setuptools_scm._file_finders.git git archive detected - fallback to listing all files
reading manifest template &#x27;MANIFEST.in&#x27;
adding license file &#x27;LICENSE&#x27;
writing manifest file &#x27;aiomysql.egg-info/SOURCES.txt&#x27;

ERROR Missing dependencies:
	setuptools&gt;=80</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 8 packages failed to build:

- python312Packages.aiomysql
- python312Packages.aiomysql.dist
- python312Packages.orm
- python312Packages.orm.dist
- python313Packages.aiomysql
- python313Packages.aiomysql.dist
- python313Packages.orm
- python313Packages.orm.dist

---

Error logs: `aarch64-darwin`

python312Packages.aiomysql
<pre>Executing pypaBuildPhase
Setting SETUPTOOLS_SCM_PRETEND_VERSION to 0.3.2
Including all tracked files automatically
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
running egg_info
creating aiomysql.egg-info
writing aiomysql.egg-info/PKG-INFO
writing dependency_links to aiomysql.egg-info/dependency_links.txt
writing requirements to aiomysql.egg-info/requires.txt
writing top-level names to aiomysql.egg-info/top_level.txt
writing manifest file &#x27;aiomysql.egg-info/SOURCES.txt&#x27;
WARNING setuptools_scm._file_finders.git git archive detected - fallback to listing all files
reading manifest template &#x27;MANIFEST.in&#x27;
adding license file &#x27;LICENSE&#x27;
writing manifest file &#x27;aiomysql.egg-info/SOURCES.txt&#x27;

ERROR Missing dependencies:
	setuptools&gt;=80</pre>
