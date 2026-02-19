From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] devpi-server: 6.15.0 -> 6.17.0
Date: Thu, 19 Feb 2026 23:08:11 +0000
Message-ID: <469865.c3930652363@nixpkgs.nixlore.dev>
In-Reply-To: <469865@nixpkgs.nixlore.dev>
References: <469865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469865#issuecomment-3930652363
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 469865`
Commit: `6122854d6785cfa54fbd29fdd4bb4e3a6e46b71f`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- devpi-client
- devpi-client.dist
- devpi-server
- devpi-server.dist
- python313Packages.devpi-ldap
- python313Packages.devpi-ldap.dist
- python314Packages.devpi-ldap
- python314Packages.devpi-ldap.dist

---
### `aarch64-linux`

  :x: 8 packages failed to build:

- devpi-client
- devpi-client.dist
- devpi-server
- devpi-server.dist
- python313Packages.devpi-ldap
- python313Packages.devpi-ldap.dist
- python314Packages.devpi-ldap
- python314Packages.devpi-ldap.dist

---
### `x86_64-darwin`

  :x: 8 packages failed to build:

- devpi-client
- devpi-client.dist
- devpi-server
- devpi-server.dist
- python313Packages.devpi-ldap
- python313Packages.devpi-ldap.dist
- python314Packages.devpi-ldap
- python314Packages.devpi-ldap.dist

---
### `aarch64-darwin`

  :x: 8 packages failed to build:

- devpi-client
- devpi-client.dist
- devpi-server
- devpi-server.dist
- python313Packages.devpi-ldap
- python313Packages.devpi-ldap.dist
- python314Packages.devpi-ldap
- python314Packages.devpi-ldap.dist

---

Error logs: `x86_64-linux`

devpi-server
<pre>Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
/nix/store/mfx6d4xq18jlpbi0cwnfhmk9hr0gb8i3-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/config/expand.py:128: SetuptoolsWarning: File &#x27;/build/source/server/CHANGELOG.short.rst&#x27; cannot be found
  for path in _filter_existing_files(_filepaths)
running egg_info
creating devpi_server.egg-info
writing devpi_server.egg-info/PKG-INFO
writing dependency_links to devpi_server.egg-info/dependency_links.txt
writing entry points to devpi_server.egg-info/entry_points.txt
writing requirements to devpi_server.egg-info/requires.txt
writing top-level names to devpi_server.egg-info/top_level.txt
writing manifest file &#x27;devpi_server.egg-info/SOURCES.txt&#x27;
reading manifest file &#x27;devpi_server.egg-info/SOURCES.txt&#x27;
reading manifest template &#x27;MANIFEST.in&#x27;
adding license file &#x27;LICENSE&#x27;
writing manifest file &#x27;devpi_server.egg-info/SOURCES.txt&#x27;

ERROR Missing dependencies:
	setuptools_changelog_shortener</pre>

---

Error logs: `aarch64-linux`

devpi-server
<pre>Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
/nix/store/5xsd63qzm0wm9zg71zmc44sp4hq1syjb-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/config/expand.py:128: SetuptoolsWarning: File &#x27;/build/source/server/CHANGELOG.short.rst&#x27; cannot be found
  for path in _filter_existing_files(_filepaths)
running egg_info
creating devpi_server.egg-info
writing devpi_server.egg-info/PKG-INFO
writing dependency_links to devpi_server.egg-info/dependency_links.txt
writing entry points to devpi_server.egg-info/entry_points.txt
writing requirements to devpi_server.egg-info/requires.txt
writing top-level names to devpi_server.egg-info/top_level.txt
writing manifest file &#x27;devpi_server.egg-info/SOURCES.txt&#x27;
reading manifest file &#x27;devpi_server.egg-info/SOURCES.txt&#x27;
reading manifest template &#x27;MANIFEST.in&#x27;
adding license file &#x27;LICENSE&#x27;
writing manifest file &#x27;devpi_server.egg-info/SOURCES.txt&#x27;

ERROR Missing dependencies:
        setuptools_changelog_shortener</pre>

---

Error logs: `x86_64-darwin`

devpi-server
<pre>Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
/nix/store/m9ysf3m6yp7dzhdl6mpjms7cqmdbyims-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/config/expand.py:128: SetuptoolsWarning: File &#x27;/nix/var/nix/builds/nix-57680-984077589/source/server/CHANGELOG.short.rst&#x27; cannot be found
  for path in _filter_existing_files(_filepaths)
running egg_info
creating devpi_server.egg-info
writing devpi_server.egg-info/PKG-INFO
writing dependency_links to devpi_server.egg-info/dependency_links.txt
writing entry points to devpi_server.egg-info/entry_points.txt
writing requirements to devpi_server.egg-info/requires.txt
writing top-level names to devpi_server.egg-info/top_level.txt
writing manifest file &#x27;devpi_server.egg-info/SOURCES.txt&#x27;
reading manifest file &#x27;devpi_server.egg-info/SOURCES.txt&#x27;
reading manifest template &#x27;MANIFEST.in&#x27;
adding license file &#x27;LICENSE&#x27;
writing manifest file &#x27;devpi_server.egg-info/SOURCES.txt&#x27;

ERROR Missing dependencies:
        setuptools_changelog_shortener</pre>

---

Error logs: `aarch64-darwin`

devpi-server
<pre>Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
/nix/store/vsv5nnyk416q6xavh03k4wbvd0z86fnf-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/config/expand.py:128: SetuptoolsWarning: File &#x27;/nix/var/nix/builds/nix-46374-3200274979/source/server/CHANGELOG.short.rst&#x27; cannot be found
  for path in _filter_existing_files(_filepaths)
running egg_info
creating devpi_server.egg-info
writing devpi_server.egg-info/PKG-INFO
writing dependency_links to devpi_server.egg-info/dependency_links.txt
writing entry points to devpi_server.egg-info/entry_points.txt
writing requirements to devpi_server.egg-info/requires.txt
writing top-level names to devpi_server.egg-info/top_level.txt
writing manifest file &#x27;devpi_server.egg-info/SOURCES.txt&#x27;
reading manifest file &#x27;devpi_server.egg-info/SOURCES.txt&#x27;
reading manifest template &#x27;MANIFEST.in&#x27;
adding license file &#x27;LICENSE&#x27;
writing manifest file &#x27;devpi_server.egg-info/SOURCES.txt&#x27;

ERROR Missing dependencies:
        setuptools_changelog_shortener</pre>
