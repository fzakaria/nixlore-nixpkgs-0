From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.azure-mgmt-containerservice: 37.0.0 -> 39.0.0
Date: Wed, 13 Aug 2025 09:07:45 +0000
Message-ID: <433316.c3182876594@nixpkgs.nixlore.dev>
In-Reply-To: <433316@nixpkgs.nixlore.dev>
References: <433316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433316#issuecomment-3182876594
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 433316`
Commit: `dc5ae149ced36b619860ed15ebdfcd7a9a7cc959`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- azure-cli
- azure-cli.dist
- vscode-extensions.ms-azuretools.vscode-bicep

  :white_check_mark: 6 packages built:

- prowler
- prowler.dist
- python312Packages.azure-mgmt-containerservice
- python312Packages.azure-mgmt-containerservice.dist
- python313Packages.azure-mgmt-containerservice
- python313Packages.azure-mgmt-containerservice.dist

---

Error logs: `x86_64-linux`

azure-cli
<pre>    cmd.load_arguments()  # this loads the arguments via reflection
    ~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/bwakqa6rybj0x2wcwmwn56wa1s9q3s22-python3.13-azure-cli-core-2.75.0/lib/python3.13/site-packages/azure/cli/core/commands/__init__.py", line 321, in load_arguments
    super().load_arguments()
    ~~~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/xgllc8h8d9sxvw09f637hdnyii0zi9h7-python3.13-knack-0.12.0/lib/python3.13/site-packages/knack/commands.py", line 104, in load_arguments
    cmd_args = self.arguments_loader()
  File "/nix/store/bwakqa6rybj0x2wcwmwn56wa1s9q3s22-python3.13-azure-cli-core-2.75.0/lib/python3.13/site-packages/azure/cli/core/commands/command_operation.py", line 124, in arguments_loader
    op = self.get_op_handler(self.op_path)
  File "/nix/store/bwakqa6rybj0x2wcwmwn56wa1s9q3s22-python3.13-azure-cli-core-2.75.0/lib/python3.13/site-packages/azure/cli/core/commands/command_operation.py", line 54, in get_op_handler
    get_versioned_sdk_path(self.cli_ctx.cloud.profile, rt,
    ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
                           operation_group=self.operation_group))
                           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/bwakqa6rybj0x2wcwmwn56wa1s9q3s22-python3.13-azure-cli-core-2.75.0/lib/python3.13/site-packages/azure/cli/core/profiles/_shared.py", line 503, in get_versioned_sdk_path
    api_version = getattr(api_version, operation_group)
  File "/nix/store/bwakqa6rybj0x2wcwmwn56wa1s9q3s22-python3.13-azure-cli-core-2.75.0/lib/python3.13/site-packages/azure/cli/core/profiles/_shared.py", line 301, in __getattr__
    raise AttributeError('Attribute {} does not exist.'.format(item))
AttributeError: Attribute managed_clusters does not exist.
To check existing issues, please visit: https://github.com/Azure/azure-cli/issues</pre>
