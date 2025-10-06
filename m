From: "osbm" <osbm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.onnxsim: init at 0.4.36
Date: Mon, 06 Oct 2025 05:15:55 +0000
Message-ID: <445155.c3369956777@nixpkgs.nixlore.dev>
In-Reply-To: <445155@nixpkgs.nixlore.dev>
References: <445155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445155#issuecomment-3369956777
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 445155`
Commit: [`83e147682cc72f1754d5ca859edafbc72e760687`](https://github.com/NixOS/nixpkgs/commit/83e147682cc72f1754d5ca859edafbc72e760687) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/83e147682cc72f1754d5ca859edafbc72e760687..pull/445155/head))
Merge: [`432805165ee737971f5df2cc12ae103706850be4`](https://github.com/NixOS/nixpkgs/commit/432805165ee737971f5df2cc12ae103706850be4)

Logs: https://github.com/osbm/nixpkgs-review-gha/actions/runs/18270603790

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.onnxsim
- python312Packages.onnxsim.dist
- python313Packages.onnxsim
- python313Packages.onnxsim.dist

---

Error logs: `x86_64-linux`

python312Packages.onnxsim
<pre>    self.run_command(cmd_name)
  File &quot;/nix/store/qjf1gcp4zlwzdcrb4gz01pjh8sxi516m-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/_distutils/cmd.py&quot;, line 357, in run_command
    self.distribution.run_command(command)
  File &quot;/nix/store/qjf1gcp4zlwzdcrb4gz01pjh8sxi516m-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/dist.py&quot;, line 1102, in run_command
    super().run_command(command)
  File &quot;/nix/store/qjf1gcp4zlwzdcrb4gz01pjh8sxi516m-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/_distutils/dist.py&quot;, line 1021, in run_command
    cmd_obj.run()
  File &quot;&lt;string&gt;&quot;, line 220, in run
  File &quot;/nix/store/qjf1gcp4zlwzdcrb4gz01pjh8sxi516m-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/_distutils/cmd.py&quot;, line 357, in run_command
    self.distribution.run_command(command)
  File &quot;/nix/store/qjf1gcp4zlwzdcrb4gz01pjh8sxi516m-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/dist.py&quot;, line 1102, in run_command
    super().run_command(command)
  File &quot;/nix/store/qjf1gcp4zlwzdcrb4gz01pjh8sxi516m-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/_distutils/dist.py&quot;, line 1021, in run_command
    cmd_obj.run()
  File &quot;&lt;string&gt;&quot;, line 194, in run
  File &quot;/nix/store/27fr7ynpilzb7rzmay73g905jbl8br4a-python3-3.12.11/lib/python3.12/subprocess.py&quot;, line 413, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/abv0zw17m9nn15j49mj4pny7jmdw0mnc-python3.12-cmake-4.1.1/bin/cmake&#x27;, &#x27;-DPython_INCLUDE_DIR=/nix/store/27fr7ynpilzb7rzmay73g905jbl8br4a-python3-3.12.11/include/python3.12&#x27;, &#x27;-DPython_EXECUTABLE=/nix/store/27fr7ynpilzb7rzmay73g905jbl8br4a-python3-3.12.11/bin/python3.12&#x27;, &#x27;-DPYTHON_EXECUTABLE=/nix/store/27fr7ynpilzb7rzmay73g905jbl8br4a-python3-3.12.11/bin/python3.12&#x27;, &#x27;-DBUILD_ONNX_PYTHON=OFF&#x27;, &#x27;-DONNXSIM_PYTHON=ON&#x27;, &#x27;-DONNXSIM_BUILTIN_ORT=OFF&#x27;, &#x27;-DONNX_USE_LITE_PROTO=OFF&#x27;, &#x27;-DCMAKE_EXPORT_COMPILE_COMMANDS=ON&#x27;, &#x27;-DONNX_NAMESPACE=onnx&#x27;, &#x27;-DPY_EXT_SUFFIX=.cpython-312-x86_64-linux-gnu.so&#x27;, &#x27;-DONNX_OPT_USE_SYSTEM_PROTOBUF=OFF&#x27;, &#x27;-DCMAKE_BUILD_TYPE=Release&#x27;, &#x27;-DONNX_ML=1&#x27;, &#x27;/build/onnxsim-0.4.36&#x27;]&#x27; returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.onnxsim
<pre>    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/yibmks4i48rxjd2z44d679881gw7p8f2-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/dist.py&quot;, line 1021, in run_command
    cmd_obj.run()
    ~~~~~~~~~~~^^
  File &quot;&lt;string&gt;&quot;, line 220, in run
  File &quot;/nix/store/yibmks4i48rxjd2z44d679881gw7p8f2-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/cmd.py&quot;, line 357, in run_command
    self.distribution.run_command(command)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/yibmks4i48rxjd2z44d679881gw7p8f2-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/dist.py&quot;, line 1102, in run_command
    super().run_command(command)
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/yibmks4i48rxjd2z44d679881gw7p8f2-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/dist.py&quot;, line 1021, in run_command
    cmd_obj.run()
    ~~~~~~~~~~~^^
  File &quot;&lt;string&gt;&quot;, line 194, in run
  File &quot;/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/lib/python3.13/subprocess.py&quot;, line 419, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/isw80hwic1hl826knr2kkd0j25hrs3yq-python3.13-cmake-4.1.1/bin/cmake&#x27;, &#x27;-DPython_INCLUDE_DIR=/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/include/python3.13&#x27;, &#x27;-DPython_EXECUTABLE=/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/bin/python3.13&#x27;, &#x27;-DPYTHON_EXECUTABLE=/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/bin/python3.13&#x27;, &#x27;-DBUILD_ONNX_PYTHON=OFF&#x27;, &#x27;-DONNXSIM_PYTHON=ON&#x27;, &#x27;-DONNXSIM_BUILTIN_ORT=OFF&#x27;, &#x27;-DONNX_USE_LITE_PROTO=OFF&#x27;, &#x27;-DCMAKE_EXPORT_COMPILE_COMMANDS=ON&#x27;, &#x27;-DONNX_NAMESPACE=onnx&#x27;, &#x27;-DPY_EXT_SUFFIX=.cpython-313-x86_64-linux-gnu.so&#x27;, &#x27;-DONNX_OPT_USE_SYSTEM_PROTOBUF=OFF&#x27;, &#x27;-DCMAKE_BUILD_TYPE=Release&#x27;, &#x27;-DONNX_ML=1&#x27;, &#x27;/build/onnxsim-0.4.36&#x27;]&#x27; returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python312Packages.onnxsim
- python312Packages.onnxsim.dist
- python313Packages.onnxsim
- python313Packages.onnxsim.dist

---

Error logs: `aarch64-linux`

python312Packages.onnxsim
<pre>    self.run_command(cmd_name)
  File &quot;/nix/store/s0m1a0521r911dh7mn3zyn7pni8wzfbx-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/_distutils/cmd.py&quot;, line 357, in run_command
    self.distribution.run_command(command)
  File &quot;/nix/store/s0m1a0521r911dh7mn3zyn7pni8wzfbx-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/dist.py&quot;, line 1102, in run_command
    super().run_command(command)
  File &quot;/nix/store/s0m1a0521r911dh7mn3zyn7pni8wzfbx-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/_distutils/dist.py&quot;, line 1021, in run_command
    cmd_obj.run()
  File &quot;&lt;string&gt;&quot;, line 220, in run
  File &quot;/nix/store/s0m1a0521r911dh7mn3zyn7pni8wzfbx-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/_distutils/cmd.py&quot;, line 357, in run_command
    self.distribution.run_command(command)
  File &quot;/nix/store/s0m1a0521r911dh7mn3zyn7pni8wzfbx-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/dist.py&quot;, line 1102, in run_command
    super().run_command(command)
  File &quot;/nix/store/s0m1a0521r911dh7mn3zyn7pni8wzfbx-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/_distutils/dist.py&quot;, line 1021, in run_command
    cmd_obj.run()
  File &quot;&lt;string&gt;&quot;, line 194, in run
  File &quot;/nix/store/n9fq90ybwm7flzhswka4i8siss56g4hq-python3-3.12.11/lib/python3.12/subprocess.py&quot;, line 413, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/r3jz0c4d15za458p9w79yxldcxp4wd2j-python3.12-cmake-4.1.1/bin/cmake&#x27;, &#x27;-DPython_INCLUDE_DIR=/nix/store/n9fq90ybwm7flzhswka4i8siss56g4hq-python3-3.12.11/include/python3.12&#x27;, &#x27;-DPython_EXECUTABLE=/nix/store/n9fq90ybwm7flzhswka4i8siss56g4hq-python3-3.12.11/bin/python3.12&#x27;, &#x27;-DPYTHON_EXECUTABLE=/nix/store/n9fq90ybwm7flzhswka4i8siss56g4hq-python3-3.12.11/bin/python3.12&#x27;, &#x27;-DBUILD_ONNX_PYTHON=OFF&#x27;, &#x27;-DONNXSIM_PYTHON=ON&#x27;, &#x27;-DONNXSIM_BUILTIN_ORT=OFF&#x27;, &#x27;-DONNX_USE_LITE_PROTO=OFF&#x27;, &#x27;-DCMAKE_EXPORT_COMPILE_COMMANDS=ON&#x27;, &#x27;-DONNX_NAMESPACE=onnx&#x27;, &#x27;-DPY_EXT_SUFFIX=.cpython-312-aarch64-linux-gnu.so&#x27;, &#x27;-DONNX_OPT_USE_SYSTEM_PROTOBUF=OFF&#x27;, &#x27;-DCMAKE_BUILD_TYPE=Release&#x27;, &#x27;-DONNX_ML=1&#x27;, &#x27;/build/onnxsim-0.4.36&#x27;]&#x27; returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.onnxsim
<pre>    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/lpcpdggrvbpwp2c532fcc1i6xmk4nss7-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/dist.py&quot;, line 1021, in run_command
    cmd_obj.run()
    ~~~~~~~~~~~^^
  File &quot;&lt;string&gt;&quot;, line 220, in run
  File &quot;/nix/store/lpcpdggrvbpwp2c532fcc1i6xmk4nss7-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/cmd.py&quot;, line 357, in run_command
    self.distribution.run_command(command)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/lpcpdggrvbpwp2c532fcc1i6xmk4nss7-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/dist.py&quot;, line 1102, in run_command
    super().run_command(command)
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/lpcpdggrvbpwp2c532fcc1i6xmk4nss7-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/dist.py&quot;, line 1021, in run_command
    cmd_obj.run()
    ~~~~~~~~~~~^^
  File &quot;&lt;string&gt;&quot;, line 194, in run
  File &quot;/nix/store/jj007xqxislbfphgwsiirsyxyif0dgss-python3-3.13.7/lib/python3.13/subprocess.py&quot;, line 419, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/6mvncmckc0psn4xz6560s5y1iv6m5hdx-python3.13-cmake-4.1.1/bin/cmake&#x27;, &#x27;-DPython_INCLUDE_DIR=/nix/store/jj007xqxislbfphgwsiirsyxyif0dgss-python3-3.13.7/include/python3.13&#x27;, &#x27;-DPython_EXECUTABLE=/nix/store/jj007xqxislbfphgwsiirsyxyif0dgss-python3-3.13.7/bin/python3.13&#x27;, &#x27;-DPYTHON_EXECUTABLE=/nix/store/jj007xqxislbfphgwsiirsyxyif0dgss-python3-3.13.7/bin/python3.13&#x27;, &#x27;-DBUILD_ONNX_PYTHON=OFF&#x27;, &#x27;-DONNXSIM_PYTHON=ON&#x27;, &#x27;-DONNXSIM_BUILTIN_ORT=OFF&#x27;, &#x27;-DONNX_USE_LITE_PROTO=OFF&#x27;, &#x27;-DCMAKE_EXPORT_COMPILE_COMMANDS=ON&#x27;, &#x27;-DONNX_NAMESPACE=onnx&#x27;, &#x27;-DPY_EXT_SUFFIX=.cpython-313-aarch64-linux-gnu.so&#x27;, &#x27;-DONNX_OPT_USE_SYSTEM_PROTOBUF=OFF&#x27;, &#x27;-DCMAKE_BUILD_TYPE=Release&#x27;, &#x27;-DONNX_ML=1&#x27;, &#x27;/build/onnxsim-0.4.36&#x27;]&#x27; returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.onnxsim
- python312Packages.onnxsim.dist
- python313Packages.onnxsim
- python313Packages.onnxsim.dist

---

Error logs: `x86_64-darwin`

python312Packages.onnxsim
<pre>    self.run_command(cmd_name)
  File &quot;/nix/store/nasp6cdrrixz4x4m6vl45x9wjac3rk3y-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/_distutils/cmd.py&quot;, line 357, in run_command
    self.distribution.run_command(command)
  File &quot;/nix/store/nasp6cdrrixz4x4m6vl45x9wjac3rk3y-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/dist.py&quot;, line 1102, in run_command
    super().run_command(command)
  File &quot;/nix/store/nasp6cdrrixz4x4m6vl45x9wjac3rk3y-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/_distutils/dist.py&quot;, line 1021, in run_command
    cmd_obj.run()
  File &quot;&lt;string&gt;&quot;, line 220, in run
  File &quot;/nix/store/nasp6cdrrixz4x4m6vl45x9wjac3rk3y-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/_distutils/cmd.py&quot;, line 357, in run_command
    self.distribution.run_command(command)
  File &quot;/nix/store/nasp6cdrrixz4x4m6vl45x9wjac3rk3y-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/dist.py&quot;, line 1102, in run_command
    super().run_command(command)
  File &quot;/nix/store/nasp6cdrrixz4x4m6vl45x9wjac3rk3y-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/_distutils/dist.py&quot;, line 1021, in run_command
    cmd_obj.run()
  File &quot;&lt;string&gt;&quot;, line 194, in run
  File &quot;/nix/store/lykhqadwwlc89lxiyvpms7hkx1nxznw6-python3-3.12.11/lib/python3.12/subprocess.py&quot;, line 413, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/rl1rfchg7gyp4vg1f86r5dm07rf4xxp2-python3.12-cmake-4.1.1/bin/cmake&#x27;, &#x27;-DPython_INCLUDE_DIR=/nix/store/lykhqadwwlc89lxiyvpms7hkx1nxznw6-python3-3.12.11/include/python3.12&#x27;, &#x27;-DPython_EXECUTABLE=/nix/store/lykhqadwwlc89lxiyvpms7hkx1nxznw6-python3-3.12.11/bin/python3.12&#x27;, &#x27;-DPYTHON_EXECUTABLE=/nix/store/lykhqadwwlc89lxiyvpms7hkx1nxznw6-python3-3.12.11/bin/python3.12&#x27;, &#x27;-DBUILD_ONNX_PYTHON=OFF&#x27;, &#x27;-DONNXSIM_PYTHON=ON&#x27;, &#x27;-DONNXSIM_BUILTIN_ORT=OFF&#x27;, &#x27;-DONNX_USE_LITE_PROTO=OFF&#x27;, &#x27;-DCMAKE_EXPORT_COMPILE_COMMANDS=ON&#x27;, &#x27;-DONNX_NAMESPACE=onnx&#x27;, &#x27;-DPY_EXT_SUFFIX=.cpython-312-darwin.so&#x27;, &#x27;-DONNX_OPT_USE_SYSTEM_PROTOBUF=OFF&#x27;, &#x27;-DCMAKE_BUILD_TYPE=Release&#x27;, &#x27;-DONNX_ML=1&#x27;, &#x27;/nix/build/nix-33836-3928027832/onnxsim-0.4.36&#x27;]&#x27; returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.onnxsim
<pre>    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/gs2j3r210sbn24jrqqjb5py2crha5f15-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/dist.py&quot;, line 1021, in run_command
    cmd_obj.run()
    ~~~~~~~~~~~^^
  File &quot;&lt;string&gt;&quot;, line 220, in run
  File &quot;/nix/store/gs2j3r210sbn24jrqqjb5py2crha5f15-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/cmd.py&quot;, line 357, in run_command
    self.distribution.run_command(command)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/gs2j3r210sbn24jrqqjb5py2crha5f15-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/dist.py&quot;, line 1102, in run_command
    super().run_command(command)
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/gs2j3r210sbn24jrqqjb5py2crha5f15-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/dist.py&quot;, line 1021, in run_command
    cmd_obj.run()
    ~~~~~~~~~~~^^
  File &quot;&lt;string&gt;&quot;, line 194, in run
  File &quot;/nix/store/sq1pdvjw1sfn54dzh7495cfc7p37qa2h-python3-3.13.7/lib/python3.13/subprocess.py&quot;, line 419, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/z1sr609kjnvd6wwny2s3c2nmiixhm929-python3.13-cmake-4.1.1/bin/cmake&#x27;, &#x27;-DPython_INCLUDE_DIR=/nix/store/sq1pdvjw1sfn54dzh7495cfc7p37qa2h-python3-3.13.7/include/python3.13&#x27;, &#x27;-DPython_EXECUTABLE=/nix/store/sq1pdvjw1sfn54dzh7495cfc7p37qa2h-python3-3.13.7/bin/python3.13&#x27;, &#x27;-DPYTHON_EXECUTABLE=/nix/store/sq1pdvjw1sfn54dzh7495cfc7p37qa2h-python3-3.13.7/bin/python3.13&#x27;, &#x27;-DBUILD_ONNX_PYTHON=OFF&#x27;, &#x27;-DONNXSIM_PYTHON=ON&#x27;, &#x27;-DONNXSIM_BUILTIN_ORT=OFF&#x27;, &#x27;-DONNX_USE_LITE_PROTO=OFF&#x27;, &#x27;-DCMAKE_EXPORT_COMPILE_COMMANDS=ON&#x27;, &#x27;-DONNX_NAMESPACE=onnx&#x27;, &#x27;-DPY_EXT_SUFFIX=.cpython-313-darwin.so&#x27;, &#x27;-DONNX_OPT_USE_SYSTEM_PROTOBUF=OFF&#x27;, &#x27;-DCMAKE_BUILD_TYPE=Release&#x27;, &#x27;-DONNX_ML=1&#x27;, &#x27;/nix/build/nix-33836-3928027833/onnxsim-0.4.36&#x27;]&#x27; returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.onnxsim
- python312Packages.onnxsim.dist
- python313Packages.onnxsim
- python313Packages.onnxsim.dist

---

Error logs: `aarch64-darwin`

python312Packages.onnxsim
<pre>    self.run_command(cmd_name)
  File &quot;/nix/store/yz5z4m2m2kp1lp0n5ydkf30ns5620nqn-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/_distutils/cmd.py&quot;, line 357, in run_command
    self.distribution.run_command(command)
  File &quot;/nix/store/yz5z4m2m2kp1lp0n5ydkf30ns5620nqn-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/dist.py&quot;, line 1102, in run_command
    super().run_command(command)
  File &quot;/nix/store/yz5z4m2m2kp1lp0n5ydkf30ns5620nqn-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/_distutils/dist.py&quot;, line 1021, in run_command
    cmd_obj.run()
  File &quot;&lt;string&gt;&quot;, line 220, in run
  File &quot;/nix/store/yz5z4m2m2kp1lp0n5ydkf30ns5620nqn-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/_distutils/cmd.py&quot;, line 357, in run_command
    self.distribution.run_command(command)
  File &quot;/nix/store/yz5z4m2m2kp1lp0n5ydkf30ns5620nqn-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/dist.py&quot;, line 1102, in run_command
    super().run_command(command)
  File &quot;/nix/store/yz5z4m2m2kp1lp0n5ydkf30ns5620nqn-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/_distutils/dist.py&quot;, line 1021, in run_command
    cmd_obj.run()
  File &quot;&lt;string&gt;&quot;, line 194, in run
  File &quot;/nix/store/d5bvj78dzx6wjnz13vawcjb3pa5hpdkv-python3-3.12.11/lib/python3.12/subprocess.py&quot;, line 413, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/wlmfkpw2pygm36pclr2il3yxj3cpik83-python3.12-cmake-4.1.1/bin/cmake&#x27;, &#x27;-DPython_INCLUDE_DIR=/nix/store/d5bvj78dzx6wjnz13vawcjb3pa5hpdkv-python3-3.12.11/include/python3.12&#x27;, &#x27;-DPython_EXECUTABLE=/nix/store/d5bvj78dzx6wjnz13vawcjb3pa5hpdkv-python3-3.12.11/bin/python3.12&#x27;, &#x27;-DPYTHON_EXECUTABLE=/nix/store/d5bvj78dzx6wjnz13vawcjb3pa5hpdkv-python3-3.12.11/bin/python3.12&#x27;, &#x27;-DBUILD_ONNX_PYTHON=OFF&#x27;, &#x27;-DONNXSIM_PYTHON=ON&#x27;, &#x27;-DONNXSIM_BUILTIN_ORT=OFF&#x27;, &#x27;-DONNX_USE_LITE_PROTO=OFF&#x27;, &#x27;-DCMAKE_EXPORT_COMPILE_COMMANDS=ON&#x27;, &#x27;-DONNX_NAMESPACE=onnx&#x27;, &#x27;-DPY_EXT_SUFFIX=.cpython-312-darwin.so&#x27;, &#x27;-DONNX_OPT_USE_SYSTEM_PROTOBUF=OFF&#x27;, &#x27;-DCMAKE_BUILD_TYPE=Release&#x27;, &#x27;-DONNX_ML=1&#x27;, &#x27;/nix/build/nix-4256-3381179606/onnxsim-0.4.36&#x27;]&#x27; returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.onnxsim
<pre>    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/0y0rnnnpzgpmlggylzrr78k13rk2yxbm-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/dist.py&quot;, line 1021, in run_command
    cmd_obj.run()
    ~~~~~~~~~~~^^
  File &quot;&lt;string&gt;&quot;, line 220, in run
  File &quot;/nix/store/0y0rnnnpzgpmlggylzrr78k13rk2yxbm-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/cmd.py&quot;, line 357, in run_command
    self.distribution.run_command(command)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/0y0rnnnpzgpmlggylzrr78k13rk2yxbm-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/dist.py&quot;, line 1102, in run_command
    super().run_command(command)
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/0y0rnnnpzgpmlggylzrr78k13rk2yxbm-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/dist.py&quot;, line 1021, in run_command
    cmd_obj.run()
    ~~~~~~~~~~~^^
  File &quot;&lt;string&gt;&quot;, line 194, in run
  File &quot;/nix/store/xjpv7j44jn7mifw8r69p7shrsh1aqmnf-python3-3.13.7/lib/python3.13/subprocess.py&quot;, line 419, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/zx5wkfp1v5ywrmm135x5p32pf7anvm5v-python3.13-cmake-4.1.1/bin/cmake&#x27;, &#x27;-DPython_INCLUDE_DIR=/nix/store/xjpv7j44jn7mifw8r69p7shrsh1aqmnf-python3-3.13.7/include/python3.13&#x27;, &#x27;-DPython_EXECUTABLE=/nix/store/xjpv7j44jn7mifw8r69p7shrsh1aqmnf-python3-3.13.7/bin/python3.13&#x27;, &#x27;-DPYTHON_EXECUTABLE=/nix/store/xjpv7j44jn7mifw8r69p7shrsh1aqmnf-python3-3.13.7/bin/python3.13&#x27;, &#x27;-DBUILD_ONNX_PYTHON=OFF&#x27;, &#x27;-DONNXSIM_PYTHON=ON&#x27;, &#x27;-DONNXSIM_BUILTIN_ORT=OFF&#x27;, &#x27;-DONNX_USE_LITE_PROTO=OFF&#x27;, &#x27;-DCMAKE_EXPORT_COMPILE_COMMANDS=ON&#x27;, &#x27;-DONNX_NAMESPACE=onnx&#x27;, &#x27;-DPY_EXT_SUFFIX=.cpython-313-darwin.so&#x27;, &#x27;-DONNX_OPT_USE_SYSTEM_PROTOBUF=OFF&#x27;, &#x27;-DCMAKE_BUILD_TYPE=Release&#x27;, &#x27;-DONNX_ML=1&#x27;, &#x27;/nix/build/nix-4256-3381179605/onnxsim-0.4.36&#x27;]&#x27; returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
