From: "juliadin" <juliadin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python313Packages.python-lsp-server
Date: Thu, 21 May 2026 05:45:20 +0000
Message-ID: <522490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/522490
X-GitHub-Login: juliadin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

try and build current version of package from github rev `1484ea3568d7f5310f2c6ba2e7c762f6d9cd16c8`

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
> adding 'pylsp/plugins/references.py'
       > adding 'pylsp/plugins/rope_autoimport.py'
       > adding 'pylsp/plugins/rope_completion.py'
       > adding 'pylsp/plugins/signature.py'
       > adding 'pylsp/plugins/symbols.py'
       > adding 'pylsp/plugins/type_definition.py'
       > adding 'pylsp/plugins/yapf_format.py'
       > adding 'python_lsp_server-1.14.0.dist-info/licenses/LICENSE'
       > adding 'python_lsp_server-1.14.0.dist-info/METADATA'
       > adding 'python_lsp_server-1.14.0.dist-info/WHEEL'
       > adding 'python_lsp_server-1.14.0.dist-info/entry_points.txt'
       > adding 'python_lsp_server-1.14.0.dist-info/top_level.txt'
       > adding 'python_lsp_server-1.14.0.dist-info/RECORD'
       > removing build/bdist.linux-x86_64/wheel
       > Successfully built python_lsp_server-1.14.0-py3-none-any.whl
       > Finished creating a wheel...
       > /build/source/dist /build/source
       > Unpacking to: unpacked/python_lsp_server-1.14.0...OK
       > Repacking wheel as ./python_lsp_server-1.14.0-py3-none-any.whl...OK
       > /build/source
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for python_lsp_server-1.14.0-py3-none-any.whl
       >   - jedi<0.20.0,>=0.17.2 not satisfied by version 0.20.0
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.9, NixOS, 26.05 (Yarara), 26.05.20260520.5958b01`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/julia/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/julia/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/julia/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/julia/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/julia/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/dkg15fqgldf1fl0asczs6fkh6yp72fxl-lix-2.94.2/share`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/2j13fkkdrf35av11p128b3cka3ygl9g4-source`

### Notify maintainers

@fabaff

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/522490
