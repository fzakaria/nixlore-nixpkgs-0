From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pulumi: 3.192.0 -> 3.253.0
Date: Thu, 23 Jul 2026 14:49:35 +0000
Message-ID: <536699.c5059853171@nixpkgs.nixlore.dev>
In-Reply-To: <536699@nixpkgs.nixlore.dev>
References: <536699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536699#issuecomment-5059853171
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 536699`
Commit: `1e0da9fd77b5a3d63519beb9e293730ea2c56cbb`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python314Packages.pulumi-aws-native
- python314Packages.pulumi-azure-native
- python314Packages.pulumi-command
- python314Packages.pulumi-random

  :white_check_mark: 13 packages built:

- pulumi
- pulumiPackages.pulumi-bun
- pulumiPackages.pulumi-go
- pulumiPackages.pulumi-nodejs
- pulumiPackages.pulumi-python
- python313Packages.pulumi
- python313Packages.pulumi-aws
- python314Packages.pulumi
- python314Packages.pulumi-aws
- python314Packages.pulumi-hcloud
- python314Packages.pulumi-kubernetes
- python314Packages.pulumi-linode
- python314Packages.pulumiverse-talos

---

### `aarch64-linux`

  :x: 4 packages failed to build:

- python314Packages.pulumi-aws-native
- python314Packages.pulumi-azure-native
- python314Packages.pulumi-command
- python314Packages.pulumi-random

  :white_check_mark: 13 packages built:

- pulumi
- pulumiPackages.pulumi-bun
- pulumiPackages.pulumi-go
- pulumiPackages.pulumi-nodejs
- pulumiPackages.pulumi-python
- python313Packages.pulumi
- python313Packages.pulumi-aws
- python314Packages.pulumi
- python314Packages.pulumi-aws
- python314Packages.pulumi-hcloud
- python314Packages.pulumi-kubernetes
- python314Packages.pulumi-linode
- python314Packages.pulumiverse-talos

---

### `aarch64-darwin`

  :x: 4 packages failed to build:

- python314Packages.pulumi-aws-native
- python314Packages.pulumi-azure-native
- python314Packages.pulumi-command
- python314Packages.pulumi-random

  :white_check_mark: 13 packages built:

- pulumi
- pulumiPackages.pulumi-bun
- pulumiPackages.pulumi-go
- pulumiPackages.pulumi-nodejs
- pulumiPackages.pulumi-python
- python313Packages.pulumi
- python313Packages.pulumi-aws
- python314Packages.pulumi
- python314Packages.pulumi-aws
- python314Packages.pulumi-hcloud
- python314Packages.pulumi-kubernetes
- python314Packages.pulumi-linode
- python314Packages.pulumiverse-talos

---

In short, the failures are a subset of Py3.14 packages, all with
> ModuleNotFoundError: No module named 'pkg_resources'

Error logs: `x86_64-linux`

python314Packages.pulumi-aws-native
<pre>  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6/lib/python3.14/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1406, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1371, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/pb1d4722jcaswr6zh4bjs3i1c8b8w8az-python3.14-pulumi-aws-native-0.38.0/lib/python3.14/site-packages/pulumi_aws_native/__init__.py&quot;, line 5, in &lt;module&gt;
    from . import _utilities
  File &quot;/nix/store/pb1d4722jcaswr6zh4bjs3i1c8b8w8az-python3.14-pulumi-aws-native-0.38.0/lib/python3.14/site-packages/pulumi_aws_native/_utilities.py&quot;, line 10, in &lt;module&gt;
    import pkg_resources
ModuleNotFoundError: No module named &#x27;pkg_resources&#x27;</pre>

python314Packages.pulumi-azure-native
<pre>  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6/lib/python3.14/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1406, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1371, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/snpl6fr93fncm6hx707x64fxmakidnqi-python3.14-pulumi-azure-native-2.13.0/lib/python3.14/site-packages/pulumi_azure_native/__init__.py&quot;, line 5, in &lt;module&gt;
    from . import _utilities
  File &quot;/nix/store/snpl6fr93fncm6hx707x64fxmakidnqi-python3.14-pulumi-azure-native-2.13.0/lib/python3.14/site-packages/pulumi_azure_native/_utilities.py&quot;, line 10, in &lt;module&gt;
    import pkg_resources
ModuleNotFoundError: No module named &#x27;pkg_resources&#x27;</pre>

python314Packages.pulumi-command
<pre>  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6/lib/python3.14/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1406, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1371, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/953g0zh5rdrxnibliin66xi45kc2y86d-python3.14-pulumi-command-0.9.0/lib/python3.14/site-packages/pulumi_command/__init__.py&quot;, line 5, in &lt;module&gt;
    from . import _utilities
  File &quot;/nix/store/953g0zh5rdrxnibliin66xi45kc2y86d-python3.14-pulumi-command-0.9.0/lib/python3.14/site-packages/pulumi_command/_utilities.py&quot;, line 10, in &lt;module&gt;
    import pkg_resources
ModuleNotFoundError: No module named &#x27;pkg_resources&#x27;</pre>

python314Packages.pulumi-random
<pre>  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6/lib/python3.14/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1406, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1371, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/4ljjamqzg1ki155qxgi5sk345vhciwv9-python3.14-pulumi-random-4.14.0/lib/python3.14/site-packages/pulumi_random/__init__.py&quot;, line 5, in &lt;module&gt;
    from . import _utilities
  File &quot;/nix/store/4ljjamqzg1ki155qxgi5sk345vhciwv9-python3.14-pulumi-random-4.14.0/lib/python3.14/site-packages/pulumi_random/_utilities.py&quot;, line 10, in &lt;module&gt;
    import pkg_resources
ModuleNotFoundError: No module named &#x27;pkg_resources&#x27;</pre>

Error logs: `aarch64-linux`

python314Packages.pulumi-aws-native
<pre>  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/ymm5c1kb7p2r6331bgcdxijayqhcbvqy-python3-3.14.6/lib/python3.14/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1406, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1371, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/r8ybs1g5afpj4afjck3aaclfs36rjy5q-python3.14-pulumi-aws-native-0.38.0/lib/python3.14/site-packages/pulumi_aws_native/__init__.py&quot;, line 5, in &lt;module&gt;
    from . import _utilities
  File &quot;/nix/store/r8ybs1g5afpj4afjck3aaclfs36rjy5q-python3.14-pulumi-aws-native-0.38.0/lib/python3.14/site-packages/pulumi_aws_native/_utilities.py&quot;, line 10, in &lt;module&gt;
    import pkg_resources
ModuleNotFoundError: No module named &#x27;pkg_resources&#x27;</pre>

python314Packages.pulumi-azure-native
<pre>  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/ymm5c1kb7p2r6331bgcdxijayqhcbvqy-python3-3.14.6/lib/python3.14/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1406, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1371, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/7ypmqb8swsc83j6c2nm4yjaj18j6f497-python3.14-pulumi-azure-native-2.13.0/lib/python3.14/site-packages/pulumi_azure_native/__init__.py&quot;, line 5, in &lt;module&gt;
    from . import _utilities
  File &quot;/nix/store/7ypmqb8swsc83j6c2nm4yjaj18j6f497-python3.14-pulumi-azure-native-2.13.0/lib/python3.14/site-packages/pulumi_azure_native/_utilities.py&quot;, line 10, in &lt;module&gt;
    import pkg_resources
ModuleNotFoundError: No module named &#x27;pkg_resources&#x27;</pre>

python314Packages.pulumi-command
<pre>  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/ymm5c1kb7p2r6331bgcdxijayqhcbvqy-python3-3.14.6/lib/python3.14/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1406, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1371, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/3svdf63ixl30zkvj2p1sadnrkz28bxi0-python3.14-pulumi-command-0.9.0/lib/python3.14/site-packages/pulumi_command/__init__.py&quot;, line 5, in &lt;module&gt;
    from . import _utilities
  File &quot;/nix/store/3svdf63ixl30zkvj2p1sadnrkz28bxi0-python3.14-pulumi-command-0.9.0/lib/python3.14/site-packages/pulumi_command/_utilities.py&quot;, line 10, in &lt;module&gt;
    import pkg_resources
ModuleNotFoundError: No module named &#x27;pkg_resources&#x27;</pre>

python314Packages.pulumi-random
<pre>  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/ymm5c1kb7p2r6331bgcdxijayqhcbvqy-python3-3.14.6/lib/python3.14/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1406, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1371, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/n6wnlrch4ms1vsvz8bkak4ad3k4dqx0r-python3.14-pulumi-random-4.14.0/lib/python3.14/site-packages/pulumi_random/__init__.py&quot;, line 5, in &lt;module&gt;
    from . import _utilities
  File &quot;/nix/store/n6wnlrch4ms1vsvz8bkak4ad3k4dqx0r-python3.14-pulumi-random-4.14.0/lib/python3.14/site-packages/pulumi_random/_utilities.py&quot;, line 10, in &lt;module&gt;
    import pkg_resources
ModuleNotFoundError: No module named &#x27;pkg_resources&#x27;</pre>

Error logs: `aarch64-darwin`

python314Packages.pulumi-aws-native
<pre>  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/0788rbnl2p558jnyjlm2s2f9r5sxpq3h-python3-3.14.6/lib/python3.14/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1406, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1371, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/0zvxdvcsiac8wrnbhlw1dms66k12v6cn-python3.14-pulumi-aws-native-0.38.0/lib/python3.14/site-packages/pulumi_aws_native/__init__.py&quot;, line 5, in &lt;module&gt;
    from . import _utilities
  File &quot;/nix/store/0zvxdvcsiac8wrnbhlw1dms66k12v6cn-python3.14-pulumi-aws-native-0.38.0/lib/python3.14/site-packages/pulumi_aws_native/_utilities.py&quot;, line 10, in &lt;module&gt;
    import pkg_resources
ModuleNotFoundError: No module named &#x27;pkg_resources&#x27;</pre>

python314Packages.pulumi-azure-native
<pre>  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/0788rbnl2p558jnyjlm2s2f9r5sxpq3h-python3-3.14.6/lib/python3.14/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1406, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1371, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/cb7yfv3yfxpps1nnkdr7hllm7jc435qz-python3.14-pulumi-azure-native-2.13.0/lib/python3.14/site-packages/pulumi_azure_native/__init__.py&quot;, line 5, in &lt;module&gt;
    from . import _utilities
  File &quot;/nix/store/cb7yfv3yfxpps1nnkdr7hllm7jc435qz-python3.14-pulumi-azure-native-2.13.0/lib/python3.14/site-packages/pulumi_azure_native/_utilities.py&quot;, line 10, in &lt;module&gt;
    import pkg_resources
ModuleNotFoundError: No module named &#x27;pkg_resources&#x27;</pre>

python314Packages.pulumi-command
<pre>  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/0788rbnl2p558jnyjlm2s2f9r5sxpq3h-python3-3.14.6/lib/python3.14/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1406, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1371, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/465q52l67w1g7xwn1mfdia3i47lp7bic-python3.14-pulumi-command-0.9.0/lib/python3.14/site-packages/pulumi_command/__init__.py&quot;, line 5, in &lt;module&gt;
    from . import _utilities
  File &quot;/nix/store/465q52l67w1g7xwn1mfdia3i47lp7bic-python3.14-pulumi-command-0.9.0/lib/python3.14/site-packages/pulumi_command/_utilities.py&quot;, line 10, in &lt;module&gt;
    import pkg_resources
ModuleNotFoundError: No module named &#x27;pkg_resources&#x27;</pre>

python314Packages.pulumi-random
<pre>  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/0788rbnl2p558jnyjlm2s2f9r5sxpq3h-python3-3.14.6/lib/python3.14/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1406, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1371, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/320mcc22gpkjpifgjqrlifavdhiwap2h-python3.14-pulumi-random-4.14.0/lib/python3.14/site-packages/pulumi_random/__init__.py&quot;, line 5, in &lt;module&gt;
    from . import _utilities
  File &quot;/nix/store/320mcc22gpkjpifgjqrlifavdhiwap2h-python3.14-pulumi-random-4.14.0/lib/python3.14/site-packages/pulumi_random/_utilities.py&quot;, line 10, in &lt;module&gt;
    import pkg_resources
ModuleNotFoundError: No module named &#x27;pkg_resources&#x27;</pre>
