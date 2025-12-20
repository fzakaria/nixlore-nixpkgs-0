From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.torchao, python3Packages.torchtune: disable tests that fail on darwin, adopt
Date: Sat, 20 Dec 2025 09:48:07 +0000
Message-ID: <471546.c3677660971@nixpkgs.nixlore.dev>
In-Reply-To: <471546@nixpkgs.nixlore.dev>
References: <471546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471546#issuecomment-3677660971
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 471546`
Commit: `8da1b71cb1336e88820338691792d3d61da3bdcd`

---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- python312Packages.executorch
- python312Packages.executorch.dist
- python312Packages.torchtune
- python312Packages.torchtune.dist
- python313Packages.executorch
- python313Packages.executorch.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.torchtune
- python312Packages.torchtune.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist

---
### `x86_64-darwin`

  :x: 4 packages failed to build:

- python312Packages.executorch
- python312Packages.executorch.dist
- python313Packages.executorch
- python313Packages.executorch.dist

  :white_check_mark: 8 packages built:

- python312Packages.torchao
- python312Packages.torchao.dist
- python312Packages.torchtune
- python312Packages.torchtune.dist
- python313Packages.torchao
- python313Packages.torchao.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- python312Packages.executorch
- python312Packages.executorch.dist
- python313Packages.executorch
- python313Packages.executorch.dist

  :white_check_mark: 8 packages built:

- python312Packages.torchao
- python312Packages.torchao.dist
- python312Packages.torchtune
- python312Packages.torchtune.dist
- python313Packages.torchao
- python313Packages.torchao.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist

---

Error logs: `x86_64-darwin`

python312Packages.executorch
<pre>  File &quot;/nix/store/dc51vn96p55b9xdz459bix681264r8mh-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/_distutils/dist.py&quot;, line 1002, in run_commands
    self.run_command(cmd)
  File &quot;/nix/store/dc51vn96p55b9xdz459bix681264r8mh-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/dist.py&quot;, line 1102, in run_command
    super().run_command(command)
  File &quot;/nix/store/dc51vn96p55b9xdz459bix681264r8mh-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/_distutils/dist.py&quot;, line 1021, in run_command
    cmd_obj.run()
  File &quot;/nix/store/dc51vn96p55b9xdz459bix681264r8mh-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/command/bdist_wheel.py&quot;, line 370, in run
    self.run_command(&quot;build&quot;)
  File &quot;/nix/store/dc51vn96p55b9xdz459bix681264r8mh-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/_distutils/cmd.py&quot;, line 357, in run_command
    self.distribution.run_command(command)
  File &quot;/nix/store/dc51vn96p55b9xdz459bix681264r8mh-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/dist.py&quot;, line 1102, in run_command
    super().run_command(command)
  File &quot;/nix/store/dc51vn96p55b9xdz459bix681264r8mh-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/_distutils/dist.py&quot;, line 1021, in run_command
    cmd_obj.run()
  File &quot;&lt;string&gt;&quot;, line 772, in run
  File &quot;/nix/store/978h7w9sbz3f6qi6ra4pp6prqflgqyqq-python3-3.12.12/lib/python3.12/subprocess.py&quot;, line 571, in run
    raise CalledProcessError(retcode, process.args,
subprocess.CalledProcessError: Command &#x27;[&#x27;cmake&#x27;, &#x27;-DPYTHON_EXECUTABLE=/nix/store/978h7w9sbz3f6qi6ra4pp6prqflgqyqq-python3-3.12.12/bin/python3.12&#x27;, &#x27;-DCMAKE_PREFIX_PATH=/nix/store/978h7w9sbz3f6qi6ra4pp6prqflgqyqq-python3-3.12.12/lib/python3.12/site-packages&#x27;, &#x27;-DCMAKE_BUILD_TYPE=Release&#x27;, &#x27;--preset&#x27;, &#x27;pybind&#x27;, &#x27;-B&#x27;, &#x27;/nix/var/nix/builds/nix-53319-3316253951/executorch/pip-out/temp.macosx-14.0-x86_64-cpython-312/cmake-out&#x27;]&#x27; returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.executorch
<pre>    ~~~~~~~~~~~^^
  File &quot;/nix/store/k1w0iz9c2arg03b465ls14km4j8qnf8f-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/command/bdist_wheel.py&quot;, line 370, in run
    self.run_command(&quot;build&quot;)
    ~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/k1w0iz9c2arg03b465ls14km4j8qnf8f-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/cmd.py&quot;, line 357, in run_command
    self.distribution.run_command(command)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/k1w0iz9c2arg03b465ls14km4j8qnf8f-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/dist.py&quot;, line 1102, in run_command
    super().run_command(command)
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/k1w0iz9c2arg03b465ls14km4j8qnf8f-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/dist.py&quot;, line 1021, in run_command
    cmd_obj.run()
    ~~~~~~~~~~~^^
  File &quot;&lt;string&gt;&quot;, line 772, in run
  File &quot;/nix/store/84s01mzl74vh69aphpl3rf07pp49pkz0-python3-3.13.9/lib/python3.13/subprocess.py&quot;, line 577, in run
    raise CalledProcessError(retcode, process.args,
                             output=stdout, stderr=stderr)
subprocess.CalledProcessError: Command &#x27;[&#x27;cmake&#x27;, &#x27;-DPYTHON_EXECUTABLE=/nix/store/84s01mzl74vh69aphpl3rf07pp49pkz0-python3-3.13.9/bin/python3.13&#x27;, &#x27;-DCMAKE_PREFIX_PATH=/nix/store/84s01mzl74vh69aphpl3rf07pp49pkz0-python3-3.13.9/lib/python3.13/site-packages&#x27;, &#x27;-DCMAKE_BUILD_TYPE=Release&#x27;, &#x27;--preset&#x27;, &#x27;pybind&#x27;, &#x27;-B&#x27;, &#x27;/nix/var/nix/builds/nix-53360-1352492505/executorch/pip-out/temp.macosx-14.0-x86_64-cpython-313/cmake-out&#x27;]&#x27; returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

---

Error logs: `aarch64-darwin`

python312Packages.executorch
<pre>  File &quot;/nix/store/zxih5r5zy3inbdnsbvgl7krz4qs5r7xa-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/_distutils/dist.py&quot;, line 1002, in run_commands
    self.run_command(cmd)
  File &quot;/nix/store/zxih5r5zy3inbdnsbvgl7krz4qs5r7xa-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/dist.py&quot;, line 1102, in run_command
    super().run_command(command)
  File &quot;/nix/store/zxih5r5zy3inbdnsbvgl7krz4qs5r7xa-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/_distutils/dist.py&quot;, line 1021, in run_command
    cmd_obj.run()
  File &quot;/nix/store/zxih5r5zy3inbdnsbvgl7krz4qs5r7xa-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/command/bdist_wheel.py&quot;, line 370, in run
    self.run_command(&quot;build&quot;)
  File &quot;/nix/store/zxih5r5zy3inbdnsbvgl7krz4qs5r7xa-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/_distutils/cmd.py&quot;, line 357, in run_command
    self.distribution.run_command(command)
  File &quot;/nix/store/zxih5r5zy3inbdnsbvgl7krz4qs5r7xa-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/dist.py&quot;, line 1102, in run_command
    super().run_command(command)
  File &quot;/nix/store/zxih5r5zy3inbdnsbvgl7krz4qs5r7xa-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/_distutils/dist.py&quot;, line 1021, in run_command
    cmd_obj.run()
  File &quot;&lt;string&gt;&quot;, line 772, in run
  File &quot;/nix/store/nrk1773m026hlgkk7vlpvc2s6zlwf1rh-python3-3.12.12/lib/python3.12/subprocess.py&quot;, line 571, in run
    raise CalledProcessError(retcode, process.args,
subprocess.CalledProcessError: Command &#x27;[&#x27;cmake&#x27;, &#x27;-DPYTHON_EXECUTABLE=/nix/store/nrk1773m026hlgkk7vlpvc2s6zlwf1rh-python3-3.12.12/bin/python3.12&#x27;, &#x27;-DCMAKE_PREFIX_PATH=/nix/store/nrk1773m026hlgkk7vlpvc2s6zlwf1rh-python3-3.12.12/lib/python3.12/site-packages&#x27;, &#x27;-DCMAKE_BUILD_TYPE=Release&#x27;, &#x27;--preset&#x27;, &#x27;pybind&#x27;, &#x27;-B&#x27;, &#x27;/nix/var/nix/builds/nix-57935-4221196046/executorch/pip-out/temp.macosx-14.0-arm64-cpython-312/cmake-out&#x27;]&#x27; returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.executorch
<pre>    ~~~~~~~~~~~^^
  File &quot;/nix/store/442mvggrnianq68l5gbkplz9pbpfcdzg-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/command/bdist_wheel.py&quot;, line 370, in run
    self.run_command(&quot;build&quot;)
    ~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/442mvggrnianq68l5gbkplz9pbpfcdzg-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/cmd.py&quot;, line 357, in run_command
    self.distribution.run_command(command)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/442mvggrnianq68l5gbkplz9pbpfcdzg-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/dist.py&quot;, line 1102, in run_command
    super().run_command(command)
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/442mvggrnianq68l5gbkplz9pbpfcdzg-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/dist.py&quot;, line 1021, in run_command
    cmd_obj.run()
    ~~~~~~~~~~~^^
  File &quot;&lt;string&gt;&quot;, line 772, in run
  File &quot;/nix/store/xcjk9ill54kjk8mzgq6yydnx9015lidg-python3-3.13.9/lib/python3.13/subprocess.py&quot;, line 577, in run
    raise CalledProcessError(retcode, process.args,
                             output=stdout, stderr=stderr)
subprocess.CalledProcessError: Command &#x27;[&#x27;cmake&#x27;, &#x27;-DPYTHON_EXECUTABLE=/nix/store/xcjk9ill54kjk8mzgq6yydnx9015lidg-python3-3.13.9/bin/python3.13&#x27;, &#x27;-DCMAKE_PREFIX_PATH=/nix/store/xcjk9ill54kjk8mzgq6yydnx9015lidg-python3-3.13.9/lib/python3.13/site-packages&#x27;, &#x27;-DCMAKE_BUILD_TYPE=Release&#x27;, &#x27;--preset&#x27;, &#x27;pybind&#x27;, &#x27;-B&#x27;, &#x27;/nix/var/nix/builds/nix-53377-3246044789/executorch/pip-out/temp.macosx-14.0-arm64-cpython-313/cmake-out&#x27;]&#x27; returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
