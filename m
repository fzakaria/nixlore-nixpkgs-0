From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.azure-mgmt-msi: 7.0.0 -> 7.1.0
Date: Wed, 13 Aug 2025 09:43:00 +0000
Message-ID: <433325.c3183024198@nixpkgs.nixlore.dev>
In-Reply-To: <433325@nixpkgs.nixlore.dev>
References: <433325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433325#issuecomment-3183024198
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 433325`
Commit: `903b894100d2e7d175d30e74505f7bf1599e7a38`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- azure-cli
- azure-cli.dist
- vscode-extensions.ms-azuretools.vscode-bicep

  :white_check_mark: 4 packages built:

- python312Packages.azure-mgmt-msi
- python312Packages.azure-mgmt-msi.dist
- python313Packages.azure-mgmt-msi
- python313Packages.azure-mgmt-msi.dist

---

Error logs: `x86_64-linux`

azure-cli
<pre>  File "/nix/store/xgllc8h8d9sxvw09f637hdnyii0zi9h7-python3.13-knack-0.12.0/lib/python3.13/site-packages/knack/commands.py", line 104, in load_arguments
    cmd_args = self.arguments_loader()
  File "/nix/store/bwakqa6rybj0x2wcwmwn56wa1s9q3s22-python3.13-azure-cli-core-2.75.0/lib/python3.13/site-packages/azure/cli/core/commands/command_operation.py", line 366, in arguments_loader
    cmd_args = self.load_getter_op_arguments(self.op_path)
  File "/nix/store/bwakqa6rybj0x2wcwmwn56wa1s9q3s22-python3.13-azure-cli-core-2.75.0/lib/python3.13/site-packages/azure/cli/core/commands/command_operation.py", line 70, in load_getter_op_arguments
    op = self.get_op_handler(getter_op_path)
  File "/nix/store/bwakqa6rybj0x2wcwmwn56wa1s9q3s22-python3.13-azure-cli-core-2.75.0/lib/python3.13/site-packages/azure/cli/core/commands/command_operation.py", line 59, in get_op_handler
    handler = import_module(mod_to_import)
  File "/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/lib/python3.13/importlib/__init__.py", line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1310, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1324, in _find_and_load_unlocked
ModuleNotFoundError: No module named 'azure.mgmt.msi.v2023_01_31'
To check existing issues, please visit: https://github.com/Azure/azure-cli/issues</pre>
