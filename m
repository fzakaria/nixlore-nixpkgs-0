From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.docling-core: 2.48.2 -> 2.48.4
Date: Wed, 08 Oct 2025 12:54:53 +0000
Message-ID: <449821.c3381379619@nixpkgs.nixlore.dev>
In-Reply-To: <449821@nixpkgs.nixlore.dev>
References: <449821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449821#issuecomment-3381379619
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 449821`
Commit: `92d37b020828dd2aed409a0186291cb23fa1995d`

---
### `x86_64-linux`

  :x: 24 packages failed to build:

- docling (python313Packages.docling)
- docling-serve (python313Packages.docling-serve)
- docling-serve.dist (python313Packages.docling-serve.dist)
- docling.dist (python313Packages.docling.dist)
- python312Packages.docling
- python312Packages.docling-jobkit
- python312Packages.docling-jobkit.dist
- python312Packages.docling-mcp
- python312Packages.docling-mcp.dist
- python312Packages.docling-parse
- python312Packages.docling-parse.dist
- python312Packages.docling-serve
- python312Packages.docling-serve.dist
- python312Packages.docling.dist
- python312Packages.llama-index-readers-docling
- python312Packages.llama-index-readers-docling.dist
- python313Packages.docling-jobkit
- python313Packages.docling-jobkit.dist
- python313Packages.docling-mcp
- python313Packages.docling-mcp.dist
- python313Packages.docling-parse
- python313Packages.docling-parse.dist
- python313Packages.llama-index-readers-docling
- python313Packages.llama-index-readers-docling.dist

  :white_check_mark: 16 packages built:

- python312Packages.deepsearch-toolkit
- python312Packages.deepsearch-toolkit.dist
- python312Packages.docling-core
- python312Packages.docling-core.dist
- python312Packages.docling-ibm-models
- python312Packages.docling-ibm-models.dist
- python312Packages.llama-index-node-parser-docling
- python312Packages.llama-index-node-parser-docling.dist
- python313Packages.deepsearch-toolkit
- python313Packages.deepsearch-toolkit.dist
- python313Packages.docling-core
- python313Packages.docling-core.dist
- python313Packages.docling-ibm-models
- python313Packages.docling-ibm-models.dist
- python313Packages.llama-index-node-parser-docling
- python313Packages.llama-index-node-parser-docling.dist

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python312Packages.docling-parse
- python312Packages.docling-parse.dist
- python313Packages.docling-parse
- python313Packages.docling-parse.dist

  :white_check_mark: 16 packages built:

- python312Packages.deepsearch-toolkit
- python312Packages.deepsearch-toolkit.dist
- python312Packages.docling-core
- python312Packages.docling-core.dist
- python312Packages.docling-ibm-models
- python312Packages.docling-ibm-models.dist
- python312Packages.llama-index-node-parser-docling
- python312Packages.llama-index-node-parser-docling.dist
- python313Packages.deepsearch-toolkit
- python313Packages.deepsearch-toolkit.dist
- python313Packages.docling-core
- python313Packages.docling-core.dist
- python313Packages.docling-ibm-models
- python313Packages.docling-ibm-models.dist
- python313Packages.llama-index-node-parser-docling
- python313Packages.llama-index-node-parser-docling.dist

---
### `aarch64-darwin`

  :x: 24 packages failed to build:

- docling (python313Packages.docling)
- docling-serve (python313Packages.docling-serve)
- docling-serve.dist (python313Packages.docling-serve.dist)
- docling.dist (python313Packages.docling.dist)
- python312Packages.docling
- python312Packages.docling-jobkit
- python312Packages.docling-jobkit.dist
- python312Packages.docling-mcp
- python312Packages.docling-mcp.dist
- python312Packages.docling-parse
- python312Packages.docling-parse.dist
- python312Packages.docling-serve
- python312Packages.docling-serve.dist
- python312Packages.docling.dist
- python312Packages.llama-index-readers-docling
- python312Packages.llama-index-readers-docling.dist
- python313Packages.docling-jobkit
- python313Packages.docling-jobkit.dist
- python313Packages.docling-mcp
- python313Packages.docling-mcp.dist
- python313Packages.docling-parse
- python313Packages.docling-parse.dist
- python313Packages.llama-index-readers-docling
- python313Packages.llama-index-readers-docling.dist

  :white_check_mark: 16 packages built:

- python312Packages.deepsearch-toolkit
- python312Packages.deepsearch-toolkit.dist
- python312Packages.docling-core
- python312Packages.docling-core.dist
- python312Packages.docling-ibm-models
- python312Packages.docling-ibm-models.dist
- python312Packages.llama-index-node-parser-docling
- python312Packages.llama-index-node-parser-docling.dist
- python313Packages.deepsearch-toolkit
- python313Packages.deepsearch-toolkit.dist
- python313Packages.docling-core
- python313Packages.docling-core.dist
- python313Packages.docling-ibm-models
- python313Packages.docling-ibm-models.dist
- python313Packages.llama-index-node-parser-docling
- python313Packages.llama-index-node-parser-docling.dist

---

Error logs: `x86_64-linux`

python312Packages.docling-parse
<pre>  File &quot;/nix/store/qjf1gcp4zlwzdcrb4gz01pjh8sxi516m-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/_distutils/cmd.py&quot;, line 357, in run_command
    self.distribution.run_command(command)
  File &quot;/nix/store/qjf1gcp4zlwzdcrb4gz01pjh8sxi516m-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/dist.py&quot;, line 1102, in run_command
    super().run_command(command)
  File &quot;/nix/store/qjf1gcp4zlwzdcrb4gz01pjh8sxi516m-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/_distutils/dist.py&quot;, line 1021, in run_command
    cmd_obj.run()
  File &quot;/nix/store/qjf1gcp4zlwzdcrb4gz01pjh8sxi516m-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/_distutils/command/build.py&quot;, line 135, in run
    self.run_command(cmd_name)
  File &quot;/nix/store/qjf1gcp4zlwzdcrb4gz01pjh8sxi516m-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/_distutils/cmd.py&quot;, line 357, in run_command
    self.distribution.run_command(command)
  File &quot;/nix/store/qjf1gcp4zlwzdcrb4gz01pjh8sxi516m-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/dist.py&quot;, line 1102, in run_command
    super().run_command(command)
  File &quot;/nix/store/qjf1gcp4zlwzdcrb4gz01pjh8sxi516m-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/_distutils/dist.py&quot;, line 1021, in run_command
    cmd_obj.run()
  File &quot;&lt;string&gt;&quot;, line 8, in run
  File &quot;/nix/store/27fr7ynpilzb7rzmay73g905jbl8br4a-python3-3.12.11/lib/python3.12/subprocess.py&quot;, line 413, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/27fr7ynpilzb7rzmay73g905jbl8br4a-python3-3.12.11/bin/python3.12&#x27;, &#x27;build.py&#x27;]&#x27; returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.docling-parse
<pre>    cmd_obj.run()
    ~~~~~~~~~~~^^
  File &quot;/nix/store/yibmks4i48rxjd2z44d679881gw7p8f2-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/command/build.py&quot;, line 135, in run
    self.run_command(cmd_name)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^
  File &quot;/nix/store/yibmks4i48rxjd2z44d679881gw7p8f2-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/cmd.py&quot;, line 357, in run_command
    self.distribution.run_command(command)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/yibmks4i48rxjd2z44d679881gw7p8f2-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/dist.py&quot;, line 1102, in run_command
    super().run_command(command)
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/yibmks4i48rxjd2z44d679881gw7p8f2-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/dist.py&quot;, line 1021, in run_command
    cmd_obj.run()
    ~~~~~~~~~~~^^
  File &quot;&lt;string&gt;&quot;, line 8, in run
  File &quot;/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/lib/python3.13/subprocess.py&quot;, line 419, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/bin/python3.13&#x27;, &#x27;build.py&#x27;]&#x27; returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

---

Error logs: `aarch64-linux`

python312Packages.docling-parse
<pre>  File &quot;/nix/store/s0m1a0521r911dh7mn3zyn7pni8wzfbx-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/_distutils/cmd.py&quot;, line 357, in run_command
    self.distribution.run_command(command)
  File &quot;/nix/store/s0m1a0521r911dh7mn3zyn7pni8wzfbx-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/dist.py&quot;, line 1102, in run_command
    super().run_command(command)
  File &quot;/nix/store/s0m1a0521r911dh7mn3zyn7pni8wzfbx-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/_distutils/dist.py&quot;, line 1021, in run_command
    cmd_obj.run()
  File &quot;/nix/store/s0m1a0521r911dh7mn3zyn7pni8wzfbx-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/_distutils/command/build.py&quot;, line 135, in run
    self.run_command(cmd_name)
  File &quot;/nix/store/s0m1a0521r911dh7mn3zyn7pni8wzfbx-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/_distutils/cmd.py&quot;, line 357, in run_command
    self.distribution.run_command(command)
  File &quot;/nix/store/s0m1a0521r911dh7mn3zyn7pni8wzfbx-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/dist.py&quot;, line 1102, in run_command
    super().run_command(command)
  File &quot;/nix/store/s0m1a0521r911dh7mn3zyn7pni8wzfbx-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/_distutils/dist.py&quot;, line 1021, in run_command
    cmd_obj.run()
  File &quot;&lt;string&gt;&quot;, line 8, in run
  File &quot;/nix/store/n9fq90ybwm7flzhswka4i8siss56g4hq-python3-3.12.11/lib/python3.12/subprocess.py&quot;, line 413, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/n9fq90ybwm7flzhswka4i8siss56g4hq-python3-3.12.11/bin/python3.12&#x27;, &#x27;build.py&#x27;]&#x27; returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.docling-parse
<pre>    cmd_obj.run()
    ~~~~~~~~~~~^^
  File &quot;/nix/store/lpcpdggrvbpwp2c532fcc1i6xmk4nss7-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/command/build.py&quot;, line 135, in run
    self.run_command(cmd_name)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^
  File &quot;/nix/store/lpcpdggrvbpwp2c532fcc1i6xmk4nss7-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/cmd.py&quot;, line 357, in run_command
    self.distribution.run_command(command)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/lpcpdggrvbpwp2c532fcc1i6xmk4nss7-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/dist.py&quot;, line 1102, in run_command
    super().run_command(command)
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/lpcpdggrvbpwp2c532fcc1i6xmk4nss7-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/dist.py&quot;, line 1021, in run_command
    cmd_obj.run()
    ~~~~~~~~~~~^^
  File &quot;&lt;string&gt;&quot;, line 8, in run
  File &quot;/nix/store/jj007xqxislbfphgwsiirsyxyif0dgss-python3-3.13.7/lib/python3.13/subprocess.py&quot;, line 419, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/jj007xqxislbfphgwsiirsyxyif0dgss-python3-3.13.7/bin/python3.13&#x27;, &#x27;build.py&#x27;]&#x27; returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

---

Error logs: `aarch64-darwin`

python312Packages.docling-parse
<pre>  File &quot;/nix/store/yz5z4m2m2kp1lp0n5ydkf30ns5620nqn-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/_distutils/cmd.py&quot;, line 357, in run_command
    self.distribution.run_command(command)
  File &quot;/nix/store/yz5z4m2m2kp1lp0n5ydkf30ns5620nqn-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/dist.py&quot;, line 1102, in run_command
    super().run_command(command)
  File &quot;/nix/store/yz5z4m2m2kp1lp0n5ydkf30ns5620nqn-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/_distutils/dist.py&quot;, line 1021, in run_command
    cmd_obj.run()
  File &quot;/nix/store/yz5z4m2m2kp1lp0n5ydkf30ns5620nqn-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/_distutils/command/build.py&quot;, line 135, in run
    self.run_command(cmd_name)
  File &quot;/nix/store/yz5z4m2m2kp1lp0n5ydkf30ns5620nqn-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/_distutils/cmd.py&quot;, line 357, in run_command
    self.distribution.run_command(command)
  File &quot;/nix/store/yz5z4m2m2kp1lp0n5ydkf30ns5620nqn-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/dist.py&quot;, line 1102, in run_command
    super().run_command(command)
  File &quot;/nix/store/yz5z4m2m2kp1lp0n5ydkf30ns5620nqn-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/_distutils/dist.py&quot;, line 1021, in run_command
    cmd_obj.run()
  File &quot;&lt;string&gt;&quot;, line 8, in run
  File &quot;/nix/store/d5bvj78dzx6wjnz13vawcjb3pa5hpdkv-python3-3.12.11/lib/python3.12/subprocess.py&quot;, line 413, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/d5bvj78dzx6wjnz13vawcjb3pa5hpdkv-python3-3.12.11/bin/python3.12&#x27;, &#x27;build.py&#x27;]&#x27; returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.docling-parse
<pre>    cmd_obj.run()
    ~~~~~~~~~~~^^
  File &quot;/nix/store/0y0rnnnpzgpmlggylzrr78k13rk2yxbm-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/command/build.py&quot;, line 135, in run
    self.run_command(cmd_name)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^
  File &quot;/nix/store/0y0rnnnpzgpmlggylzrr78k13rk2yxbm-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/cmd.py&quot;, line 357, in run_command
    self.distribution.run_command(command)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/0y0rnnnpzgpmlggylzrr78k13rk2yxbm-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/dist.py&quot;, line 1102, in run_command
    super().run_command(command)
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/0y0rnnnpzgpmlggylzrr78k13rk2yxbm-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/dist.py&quot;, line 1021, in run_command
    cmd_obj.run()
    ~~~~~~~~~~~^^
  File &quot;&lt;string&gt;&quot;, line 8, in run
  File &quot;/nix/store/xjpv7j44jn7mifw8r69p7shrsh1aqmnf-python3-3.13.7/lib/python3.13/subprocess.py&quot;, line 419, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/xjpv7j44jn7mifw8r69p7shrsh1aqmnf-python3-3.13.7/bin/python3.13&#x27;, &#x27;build.py&#x27;]&#x27; returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
