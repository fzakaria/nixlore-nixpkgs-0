From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] setuptools-git-versioning: fix package version
Date: Mon, 04 Aug 2025 17:26:38 +0000
Message-ID: <430881.c3151746113@nixpkgs.nixlore.dev>
In-Reply-To: <430881@nixpkgs.nixlore.dev>
References: <430881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430881#issuecomment-3151746113
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 430881`

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/16729589117

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- joycond-cemuhook
- joycond-cemuhook.dist

  :white_check_mark: 24 packages built:

- gcp-scanner
- gcp-scanner.dist
- python312Packages.bokeh-sampledata
- python312Packages.bokeh-sampledata.dist
- python312Packages.hvplot
- python312Packages.hvplot.dist
- python312Packages.intake
- python312Packages.intake.dist
- python312Packages.kbcstorage
- python312Packages.kbcstorage.dist
- python312Packages.pydmd
- python312Packages.pydmd.dist
- python312Packages.setuptools-git-versioning
- python312Packages.setuptools-git-versioning.dist
- python313Packages.bokeh-sampledata
- python313Packages.bokeh-sampledata.dist
- python313Packages.hvplot
- python313Packages.hvplot.dist
- python313Packages.intake
- python313Packages.intake.dist
- python313Packages.kbcstorage
- python313Packages.kbcstorage.dist
- python313Packages.setuptools-git-versioning
- python313Packages.setuptools-git-versioning.dist

---

Error logs: `x86_64-linux`

joycond-cemuhook
<pre>
        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  self._finalize_license_expression()
running egg_info
creating src/joycond_cemuhook.egg-info
writing src/joycond_cemuhook.egg-info/PKG-INFO
writing dependency_links to src/joycond_cemuhook.egg-info/dependency_links.txt
writing entry points to src/joycond_cemuhook.egg-info/entry_points.txt
writing requirements to src/joycond_cemuhook.egg-info/requires.txt
writing top-level names to src/joycond_cemuhook.egg-info/top_level.txt
writing manifest file 'src/joycond_cemuhook.egg-info/SOURCES.txt'
reading manifest file 'src/joycond_cemuhook.egg-info/SOURCES.txt'
adding license file 'LICENSE'
writing manifest file 'src/joycond_cemuhook.egg-info/SOURCES.txt'

ERROR Missing dependencies:
	setuptools-git-versioning<2</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- joycond-cemuhook
- joycond-cemuhook.dist

  :white_check_mark: 24 packages built:

- gcp-scanner
- gcp-scanner.dist
- python312Packages.bokeh-sampledata
- python312Packages.bokeh-sampledata.dist
- python312Packages.hvplot
- python312Packages.hvplot.dist
- python312Packages.intake
- python312Packages.intake.dist
- python312Packages.kbcstorage
- python312Packages.kbcstorage.dist
- python312Packages.pydmd
- python312Packages.pydmd.dist
- python312Packages.setuptools-git-versioning
- python312Packages.setuptools-git-versioning.dist
- python313Packages.bokeh-sampledata
- python313Packages.bokeh-sampledata.dist
- python313Packages.hvplot
- python313Packages.hvplot.dist
- python313Packages.intake
- python313Packages.intake.dist
- python313Packages.kbcstorage
- python313Packages.kbcstorage.dist
- python313Packages.setuptools-git-versioning
- python313Packages.setuptools-git-versioning.dist

---

Error logs: `aarch64-linux`

joycond-cemuhook
<pre>
        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  self._finalize_license_expression()
running egg_info
creating src/joycond_cemuhook.egg-info
writing src/joycond_cemuhook.egg-info/PKG-INFO
writing dependency_links to src/joycond_cemuhook.egg-info/dependency_links.txt
writing entry points to src/joycond_cemuhook.egg-info/entry_points.txt
writing requirements to src/joycond_cemuhook.egg-info/requires.txt
writing top-level names to src/joycond_cemuhook.egg-info/top_level.txt
writing manifest file 'src/joycond_cemuhook.egg-info/SOURCES.txt'
reading manifest file 'src/joycond_cemuhook.egg-info/SOURCES.txt'
adding license file 'LICENSE'
writing manifest file 'src/joycond_cemuhook.egg-info/SOURCES.txt'

ERROR Missing dependencies:
	setuptools-git-versioning<2</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python312Packages.pydmd
- python312Packages.pydmd.dist

  :white_check_mark: 22 packages built:

- gcp-scanner
- gcp-scanner.dist
- python312Packages.bokeh-sampledata
- python312Packages.bokeh-sampledata.dist
- python312Packages.hvplot
- python312Packages.hvplot.dist
- python312Packages.intake
- python312Packages.intake.dist
- python312Packages.kbcstorage
- python312Packages.kbcstorage.dist
- python312Packages.setuptools-git-versioning
- python312Packages.setuptools-git-versioning.dist
- python313Packages.bokeh-sampledata
- python313Packages.bokeh-sampledata.dist
- python313Packages.hvplot
- python313Packages.hvplot.dist
- python313Packages.intake
- python313Packages.intake.dist
- python313Packages.kbcstorage
- python313Packages.kbcstorage.dist
- python313Packages.setuptools-git-versioning
- python313Packages.setuptools-git-versioning.dist

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python313Packages.hvplot
- python313Packages.hvplot.dist
- python313Packages.intake
- python313Packages.intake.dist

  :white_check_mark: 20 packages built:

- gcp-scanner
- gcp-scanner.dist
- python312Packages.bokeh-sampledata
- python312Packages.bokeh-sampledata.dist
- python312Packages.hvplot
- python312Packages.hvplot.dist
- python312Packages.intake
- python312Packages.intake.dist
- python312Packages.kbcstorage
- python312Packages.kbcstorage.dist
- python312Packages.pydmd
- python312Packages.pydmd.dist
- python312Packages.setuptools-git-versioning
- python312Packages.setuptools-git-versioning.dist
- python313Packages.bokeh-sampledata
- python313Packages.bokeh-sampledata.dist
- python313Packages.kbcstorage
- python313Packages.kbcstorage.dist
- python313Packages.setuptools-git-versioning
- python313Packages.setuptools-git-versioning.dist
