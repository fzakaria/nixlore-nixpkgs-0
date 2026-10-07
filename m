From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeipmi: 1.6.19 -> 1.6.20
Date: Wed, 07 Oct 2026 03:21:15 +0000
Message-ID: <570876.c6030215074@nixpkgs.nixlore.dev>
In-Reply-To: <570876@nixpkgs.nixlore.dev>
References: <570876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570876#issuecomment-6030215074
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 570876 --include-pr 564427 --additional-package nixosTests.prometheus-exporters.ipmi`
Commit: `bc98195633f180430e579221c0971b93a5360372`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.pyslurm
- python314Packages.pyslurm

  :white_check_mark: 1 test built:

- nixosTests.prometheus-exporters.ipmi

  :white_check_mark: 12 packages built:

- conman
- freeipmi
- indi-3rdparty.indi-nut
- indi-full-nonfree
- netdata
- netdataCloud
- nix-scheduler-hook
- nut
- prometheus-ipmi-exporter
- slurm
- slurm-spank-stunnel
- slurm-spank-x11

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python313Packages.pyslurm
- python314Packages.pyslurm

  :white_check_mark: 1 test built:

- nixosTests.prometheus-exporters.ipmi

  :white_check_mark: 12 packages built:

- conman
- freeipmi
- indi-3rdparty.indi-nut
- indi-full-nonfree
- netdata
- netdataCloud
- nix-scheduler-hook
- nut
- prometheus-ipmi-exporter
- slurm
- slurm-spank-stunnel
- slurm-spank-x11

---
### `aarch64-darwin`

  :white_check_mark: 3 packages built:

- freeipmi
- nut
- prometheus-ipmi-exporter

---

python313Packages.pyslurm
<pre>        cmd,
        ^^^^
    ...&lt;3 lines&gt;...
        self._arbitrary_args(config_settings),
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File &quot;/nix/store/vyhkyqryafmm3jp6fqmi9vfk28jmnxxi-python3.13-setuptools-83.0.0/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 410, in _build_with_temp_dir
    self.run_setup()
    ~~~~~~~~~~~~~~^^
  File &quot;/nix/store/vyhkyqryafmm3jp6fqmi9vfk28jmnxxi-python3.13-setuptools-83.0.0/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 317, in run_setup
    exec(code, locals())
    ~~~~^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 227, in &lt;module&gt;
  File &quot;&lt;string&gt;&quot;, line 207, in setup_package
  File &quot;&lt;string&gt;&quot;, line 109, in check_version
RuntimeError: Slurm version mismatch: requires Slurm 25.11, found 26.5

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python314Packages.pyslurm
<pre>        cmd,
        ^^^^
    ...&lt;3 lines&gt;...
        self._arbitrary_args(config_settings),
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File &quot;/nix/store/fiwq290ghcn0zx89nkqvjfi5a0g5nd13-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 410, in _build_with_temp_dir
    self.run_setup()
    ~~~~~~~~~~~~~~^^
  File &quot;/nix/store/fiwq290ghcn0zx89nkqvjfi5a0g5nd13-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 317, in run_setup
    exec(code, locals())
    ~~~~^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 227, in &lt;module&gt;
  File &quot;&lt;string&gt;&quot;, line 207, in setup_package
  File &quot;&lt;string&gt;&quot;, line 109, in check_version
RuntimeError: Slurm version mismatch: requires Slurm 25.11, found 26.5

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

---

python313Packages.pyslurm
<pre>        cmd,
        ^^^^
    ...&lt;3 lines&gt;...
        self._arbitrary_args(config_settings),
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File &quot;/nix/store/wnla8fjpg8ppbr7xz7rrg6yz6y3c83il-python3.13-setuptools-83.0.0/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 410, in _build_with_temp_dir
    self.run_setup()
    ~~~~~~~~~~~~~~^^
  File &quot;/nix/store/wnla8fjpg8ppbr7xz7rrg6yz6y3c83il-python3.13-setuptools-83.0.0/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 317, in run_setup
    exec(code, locals())
    ~~~~^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 227, in &lt;module&gt;
  File &quot;&lt;string&gt;&quot;, line 207, in setup_package
  File &quot;&lt;string&gt;&quot;, line 109, in check_version
RuntimeError: Slurm version mismatch: requires Slurm 25.11, found 26.5

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python314Packages.pyslurm
<pre>        cmd,
        ^^^^
    ...&lt;3 lines&gt;...
        self._arbitrary_args(config_settings),
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File &quot;/nix/store/isv6zwb5wfnn6sb1w1skg3cvlq83mh3n-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 410, in _build_with_temp_dir
    self.run_setup()
    ~~~~~~~~~~~~~~^^
  File &quot;/nix/store/isv6zwb5wfnn6sb1w1skg3cvlq83mh3n-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 317, in run_setup
    exec(code, locals())
    ~~~~^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 227, in &lt;module&gt;
  File &quot;&lt;string&gt;&quot;, line 207, in setup_package
  File &quot;&lt;string&gt;&quot;, line 109, in check_version
RuntimeError: Slurm version mismatch: requires Slurm 25.11, found 26.5

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
