From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.azure-mgmt-web: 9.0.0 -> 10.0.0
Date: Tue, 09 Sep 2025 20:10:59 +0000
Message-ID: <441557.c3272120229@nixpkgs.nixlore.dev>
In-Reply-To: <441557@nixpkgs.nixlore.dev>
References: <441557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441557#issuecomment-3272120229
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 441557`
Commit: `bbbbd7575777d75a70d8e224dce3c9e13cb8ff10`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- azure-cli
- azure-cli.dist
- prowler
- prowler.dist
- vscode-extensions.ms-azuretools.vscode-bicep

  :white_check_mark: 4 packages built:

- python312Packages.azure-mgmt-web
- python312Packages.azure-mgmt-web.dist
- python313Packages.azure-mgmt-web
- python313Packages.azure-mgmt-web.dist

---

Error logs: `x86_64-linux`

azure-cli
<pre>    super().load_arguments()
    ~~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/ai8v427i2jwj997k8v0sm72zaxc8grcr-python3.13-knack-0.12.0/lib/python3.13/site-packages/knack/commands.py&quot;, line 104, in load_arguments
    cmd_args = self.arguments_loader()
  File &quot;/nix/store/cm7d5jddzgbd179mzlbdg1pq8jchrz7x-python3.13-azure-cli-core-2.77.0/lib/python3.13/site-packages/azure/cli/core/commands/command_operation.py&quot;, line 124, in arguments_loader
    op = self.get_op_handler(self.op_path)
  File &quot;/nix/store/cm7d5jddzgbd179mzlbdg1pq8jchrz7x-python3.13-azure-cli-core-2.77.0/lib/python3.13/site-packages/azure/cli/core/commands/command_operation.py&quot;, line 59, in get_op_handler
    handler = import_module(mod_to_import)
  File &quot;/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1310, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1324, in _find_and_load_unlocked
ModuleNotFoundError: No module named &#x27;azure.mgmt.web.v2024_11_01&#x27;
To check existing issues, please visit: https://github.com/Azure/azure-cli/issues</pre>
