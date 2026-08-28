From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyopencl: 2026.1.2 -> 2026.1.4
Date: Fri, 28 Aug 2026 16:18:30 +0000
Message-ID: <557412.c5454941218@nixpkgs.nixlore.dev>
In-Reply-To: <557412@nixpkgs.nixlore.dev>
References: <557412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557412#issuecomment-5454941218
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 557412`
Commit: `e2c743f532ca0f861da91e22b0bb6bae33b292c6`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- sasview

  :white_check_mark: 4 packages built:

- python313Packages.pyopencl
- python313Packages.reikna
- python314Packages.pyopencl
- python314Packages.reikna

---
### `aarch64-linux`

  :x: 1 package failed to build:

- sasview

  :white_check_mark: 4 packages built:

- python313Packages.pyopencl
- python313Packages.reikna
- python314Packages.pyopencl
- python314Packages.reikna

---
### `aarch64-darwin`

  :white_check_mark: 4 packages built:

- python313Packages.pyopencl
- python313Packages.reikna
- python314Packages.pyopencl
- python314Packages.reikna

---

sasview
<pre>  File &quot;/nix/store/0f1q2jjdccwmijwr1g1wa7dmyljxnr4b-python3.14-hatchling-1.31.0/lib/python3.14/site-packages/hatchling/build.py&quot;, line 58, in build_wheel
    return os.path.basename(next(builder.build(directory=wheel_directory, versions=[&quot;standard&quot;])))
                            ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/0f1q2jjdccwmijwr1g1wa7dmyljxnr4b-python3.14-hatchling-1.31.0/lib/python3.14/site-packages/hatchling/builders/plugin/interface.py&quot;, line 157, in build
    artifact = version_api[version](directory, **build_data)
  File &quot;/nix/store/0f1q2jjdccwmijwr1g1wa7dmyljxnr4b-python3.14-hatchling-1.31.0/lib/python3.14/site-packages/hatchling/builders/wheel.py&quot;, line 529, in build_standard
    record = archive.add_file(included_file)
  File &quot;/nix/store/0f1q2jjdccwmijwr1g1wa7dmyljxnr4b-python3.14-hatchling-1.31.0/lib/python3.14/site-packages/hatchling/builders/wheel.py&quot;, line 135, in add_file
    with open(included_file.path, &quot;rb&quot;) as in_file, self.zf.open(zip_info, &quot;w&quot;) as out_file:
                                                    ~~~~~~~~~~~~^^^^^^^^^^^^^^^
  File &quot;/nix/store/0f1q2jjdccwmijwr1g1wa7dmyljxnr4b-python3.14-hatchling-1.31.0/lib/python3.14/site-packages/hatchling/builders/wheel.py&quot;, line 82, in open
    raise ValueError(message)
ValueError: A second file is being added to the wheel archive at the same path: `sas/example_data/README.txt`.

The most likely cause of this is an entry in the `tool.hatch.build.targets.wheel.force-include` table. See: https://hatch.pypa.io/1.8/config/build/#forced-inclusion

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

---

sasview
<pre>  File &quot;/nix/store/1kp1pj1p2l015vm4dbfc23vzbwl87nhl-python3.14-hatchling-1.31.0/lib/python3.14/site-packages/hatchling/build.py&quot;, line 58, in build_wheel
    return os.path.basename(next(builder.build(directory=wheel_directory, versions=[&quot;standard&quot;])))
                            ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/1kp1pj1p2l015vm4dbfc23vzbwl87nhl-python3.14-hatchling-1.31.0/lib/python3.14/site-packages/hatchling/builders/plugin/interface.py&quot;, line 157, in build
    artifact = version_api[version](directory, **build_data)
  File &quot;/nix/store/1kp1pj1p2l015vm4dbfc23vzbwl87nhl-python3.14-hatchling-1.31.0/lib/python3.14/site-packages/hatchling/builders/wheel.py&quot;, line 529, in build_standard
    record = archive.add_file(included_file)
  File &quot;/nix/store/1kp1pj1p2l015vm4dbfc23vzbwl87nhl-python3.14-hatchling-1.31.0/lib/python3.14/site-packages/hatchling/builders/wheel.py&quot;, line 135, in add_file
    with open(included_file.path, &quot;rb&quot;) as in_file, self.zf.open(zip_info, &quot;w&quot;) as out_file:
                                                    ~~~~~~~~~~~~^^^^^^^^^^^^^^^
  File &quot;/nix/store/1kp1pj1p2l015vm4dbfc23vzbwl87nhl-python3.14-hatchling-1.31.0/lib/python3.14/site-packages/hatchling/builders/wheel.py&quot;, line 82, in open
    raise ValueError(message)
ValueError: A second file is being added to the wheel archive at the same path: `sas/example_data/README.txt`.

The most likely cause of this is an entry in the `tool.hatch.build.targets.wheel.force-include` table. See: https://hatch.pypa.io/1.8/config/build/#forced-inclusion

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
