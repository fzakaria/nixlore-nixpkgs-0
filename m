From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freeipmi: enable for darwin; nut: enable for darwin
Date: Sat, 24 Jan 2026 02:55:46 +0000
Message-ID: <483240.c3793605396@nixpkgs.nixlore.dev>
In-Reply-To: <483240@nixpkgs.nixlore.dev>
References: <483240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483240#issuecomment-3793605396
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 483240`
Commit: `b9d1f0d186b4b5cebab15bb8aaceb9b093610b97`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.pyslurm
- python313Packages.pyslurm.dist
- python314Packages.pyslurm
- python314Packages.pyslurm.dist

  :white_check_mark: 12 packages built:

- conman
- freeipmi
- indi-3rdparty.indi-nut
- indi-full-nonfree
- netdata
- netdataCloud
- nut
- prometheus-ipmi-exporter
- slurm
- slurm-spank-stunnel
- slurm-spank-x11
- slurm.dev

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python313Packages.pyslurm
- python313Packages.pyslurm.dist
- python314Packages.pyslurm
- python314Packages.pyslurm.dist

  :white_check_mark: 12 packages built:

- conman
- freeipmi
- indi-3rdparty.indi-nut
- indi-full-nonfree
- netdata
- netdataCloud
- nut
- prometheus-ipmi-exporter
- slurm
- slurm-spank-stunnel
- slurm-spank-x11
- slurm.dev

---
### `x86_64-darwin`

  :white_check_mark: 3 packages built:

- freeipmi
- nut
- prometheus-ipmi-exporter

---
### `aarch64-darwin`

  :white_check_mark: 3 packages built:

- freeipmi
- nut
- prometheus-ipmi-exporter

---

Error logs: `x86_64-linux`

python313Packages.pyslurm
<pre>           ~~~~~~~~~~~~~~~~~~~~~~~~~^
        cmd,
        ^^^^
    ...&lt;3 lines&gt;...
        self._arbitrary_args(config_settings),
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File &quot;/nix/store/mfx6d4xq18jlpbi0cwnfhmk9hr0gb8i3-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 404, in _build_with_temp_dir
    self.run_setup()
    ~~~~~~~~~~~~~~^^
  File &quot;/nix/store/mfx6d4xq18jlpbi0cwnfhmk9hr0gb8i3-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 317, in run_setup
    exec(code, locals())
    ~~~~^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 279, in &lt;module&gt;
  File &quot;&lt;string&gt;&quot;, line 267, in setup_package
  File &quot;&lt;string&gt;&quot;, line 176, in check_version
RuntimeError: Slurm version mismatch: requires Slurm 25.5, found 25.11

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python314Packages.pyslurm
<pre>           ~~~~~~~~~~~~~~~~~~~~~~~~~^
        cmd,
        ^^^^
    ...&lt;3 lines&gt;...
        self._arbitrary_args(config_settings),
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File &quot;/nix/store/anlam155x0g13kq77cxrjdwq1jcbr5nv-python3.14-setuptools-80.9.0/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 404, in _build_with_temp_dir
    self.run_setup()
    ~~~~~~~~~~~~~~^^
  File &quot;/nix/store/anlam155x0g13kq77cxrjdwq1jcbr5nv-python3.14-setuptools-80.9.0/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 317, in run_setup
    exec(code, locals())
    ~~~~^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 279, in &lt;module&gt;
  File &quot;&lt;string&gt;&quot;, line 267, in setup_package
  File &quot;&lt;string&gt;&quot;, line 176, in check_version
RuntimeError: Slurm version mismatch: requires Slurm 25.5, found 25.11

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

---

Error logs: `aarch64-linux`

python313Packages.pyslurm
<pre>           ~~~~~~~~~~~~~~~~~~~~~~~~~^
        cmd,
        ^^^^
    ...&lt;3 lines&gt;...
        self._arbitrary_args(config_settings),
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File &quot;/nix/store/5xsd63qzm0wm9zg71zmc44sp4hq1syjb-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 404, in _build_with_temp_dir
    self.run_setup()
    ~~~~~~~~~~~~~~^^
  File &quot;/nix/store/5xsd63qzm0wm9zg71zmc44sp4hq1syjb-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 317, in run_setup
    exec(code, locals())
    ~~~~^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 279, in &lt;module&gt;
  File &quot;&lt;string&gt;&quot;, line 267, in setup_package
  File &quot;&lt;string&gt;&quot;, line 176, in check_version
RuntimeError: Slurm version mismatch: requires Slurm 25.5, found 25.11

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python314Packages.pyslurm
<pre>           ~~~~~~~~~~~~~~~~~~~~~~~~~^
        cmd,
        ^^^^
    ...&lt;3 lines&gt;...
        self._arbitrary_args(config_settings),
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File &quot;/nix/store/v8gc6rqpmiak0p5hgd11dpcdzv6qdmi9-python3.14-setuptools-80.9.0/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 404, in _build_with_temp_dir
    self.run_setup()
    ~~~~~~~~~~~~~~^^
  File &quot;/nix/store/v8gc6rqpmiak0p5hgd11dpcdzv6qdmi9-python3.14-setuptools-80.9.0/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 317, in run_setup
    exec(code, locals())
    ~~~~^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 279, in &lt;module&gt;
  File &quot;&lt;string&gt;&quot;, line 267, in setup_package
  File &quot;&lt;string&gt;&quot;, line 176, in check_version
RuntimeError: Slurm version mismatch: requires Slurm 25.5, found 25.11

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
