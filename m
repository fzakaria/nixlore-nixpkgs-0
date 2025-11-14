From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.visions: skip failing tests, cleanup
Date: Fri, 14 Nov 2025 19:01:33 +0000
Message-ID: <461592.c3534157328@nixpkgs.nixlore.dev>
In-Reply-To: <461592@nixpkgs.nixlore.dev>
References: <461592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461592#issuecomment-3534157328
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 461592`
Commit: `600d119649dde4e2c33d2ca08beb2e7da6a8ed54`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.ydata-profiling
- python312Packages.ydata-profiling.dist
- python313Packages.ydata-profiling
- python313Packages.ydata-profiling.dist

  :white_check_mark: 4 packages built:

- python312Packages.visions
- python312Packages.visions.dist
- python313Packages.visions
- python313Packages.visions.dist

---

Error logs: `x86_64-linux`

python312Packages.ydata-profiling
<pre>writing entry points to src/ydata_profiling.egg-info/entry_points.txt
writing requirements to src/ydata_profiling.egg-info/requires.txt
writing top-level names to src/ydata_profiling.egg-info/top_level.txt
writing manifest file 'src/ydata_profiling.egg-info/SOURCES.txt'
reading manifest file 'src/ydata_profiling.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
warning: no files found matching 'requirements*.txt'
warning: no previously-included files found matching 'commitlint.config.js'
warning: no previously-included files found matching 'docs'
warning: no previously-included files found matching 'examples'
warning: no previously-included files found matching 'tests'
warning: no previously-included files found matching 'docsrc'
warning: no previously-included files found matching '.devcontainer'
warning: no previously-included files matching '*' found under directory 'docsrc'
adding license file 'LICENSE'
writing manifest file 'src/ydata_profiling.egg-info/SOURCES.txt'

ERROR Missing dependencies:
	setuptools<80.0.0,>=72.0.0
	setuptools-scm<9.0.0,>=8.0.0</pre>
