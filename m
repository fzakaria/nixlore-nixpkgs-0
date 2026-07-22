From: "cloudaxes" <cloudaxes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bottles: cannot create bottle with ge-proton11-1 runner
Date: Wed, 22 Jul 2026 14:21:43 +0000
Message-ID: <544576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544576
X-GitHub-Login: cloudaxes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

In bottles (wine bottles), trying to create a new bottle with runner ge-proton11-1 errors out on the step of installing dependency d3dx9.  This error does not occur on nixpkgs 26.05.

### Steps to reproduce

Attempt to create a new bottle in bottles.

### Expected behaviour

The bottle should be created

### Screenshots

_No response_

### Relevant log output

```console
22:18:55 (INFO) Applying environment: [gaming]… 
22:18:55 (INFO) Installing DXVK… 
/home/user/.local/share/bottles/dxvk/dxvk-3.0.2/x32/d3d8.dll -> /home/user/.local/share/bottles/bottles/bottle-ge-proton-11-1/drive_c/windows/syswow64/d3d8.dll
/home/user/.local/share/bottles/dxvk/dxvk-3.0.2/x32/d3d9.dll -> /home/user/.local/share/bottles/bottles/bottle-ge-proton-11-1/drive_c/windows/syswow64/d3d9.dll
/home/user/.local/share/bottles/dxvk/dxvk-3.0.2/x32/d3d10core.dll -> /home/user/.local/share/bottles/bottles/bottle-ge-proton-11-1/drive_c/windows/syswow64/d3d10core.dll
/home/user/.local/share/bottles/dxvk/dxvk-3.0.2/x32/d3d11.dll -> /home/user/.local/share/bottles/bottles/bottle-ge-proton-11-1/drive_c/windows/syswow64/d3d11.dll
/home/user/.local/share/bottles/dxvk/dxvk-3.0.2/x32/dxgi.dll -> /home/user/.local/share/bottles/bottles/bottle-ge-proton-11-1/drive_c/windows/syswow64/dxgi.dll
/home/user/.local/share/bottles/dxvk/dxvk-3.0.2/x64/d3d8.dll -> /home/user/.local/share/bottles/bottles/bottle-ge-proton-11-1/drive_c/windows/system32/d3d8.dll
/home/user/.local/share/bottles/dxvk/dxvk-3.0.2/x64/d3d9.dll -> /home/user/.local/share/bottles/bottles/bottle-ge-proton-11-1/drive_c/windows/system32/d3d9.dll
/home/user/.local/share/bottles/dxvk/dxvk-3.0.2/x64/d3d10core.dll -> /home/user/.local/share/bottles/bottles/bottle-ge-proton-11-1/drive_c/windows/system32/d3d10core.dll
/home/user/.local/share/bottles/dxvk/dxvk-3.0.2/x64/d3d11.dll -> /home/user/.local/share/bottles/bottles/bottle-ge-proton-11-1/drive_c/windows/system32/d3d11.dll
/home/user/.local/share/bottles/dxvk/dxvk-3.0.2/x64/dxgi.dll -> /home/user/.local/share/bottles/bottles/bottle-ge-proton-11-1/drive_c/windows/system32/dxgi.dll
22:18:55 (INFO) Importing bundle to bottle-ge-proton-11-1 registry 
22:18:55 (INFO) Using Wine Registry CLI -- import_bundle 
22:18:56 (WARNING) ntsync requested but unavailable, falling back to fsync 
22:18:56 (INFO) Executing command: /home/user/.local/share/bottles/runners/ge-proton11-1/files/bin/wine reg import /home/user/.local/share/bottles/temp/6b97df94-2dd1-4326-911a-cc6b53ee6424.reg 
fsync: up and running.
22:18:56 (INFO) Import bundle result: '' 
22:18:56 (INFO) Installing VKD3D… 
/home/user/.local/share/bottles/vkd3d/vkd3d-proton-3.0.1-3-074c5b6/x86/d3d12.dll -> /home/user/.local/share/bottles/bottles/bottle-ge-proton-11-1/drive_c/windows/syswow64/d3d12.dll
/home/user/.local/share/bottles/vkd3d/vkd3d-proton-3.0.1-3-074c5b6/x86/d3d12core.dll -> /home/user/.local/share/bottles/bottles/bottle-ge-proton-11-1/drive_c/windows/syswow64/d3d12core.dll
/home/user/.local/share/bottles/vkd3d/vkd3d-proton-3.0.1-3-074c5b6/x64/d3d12.dll -> /home/user/.local/share/bottles/bottles/bottle-ge-proton-11-1/drive_c/windows/system32/d3d12.dll
/home/user/.local/share/bottles/vkd3d/vkd3d-proton-3.0.1-3-074c5b6/x64/d3d12core.dll -> /home/user/.local/share/bottles/bottles/bottle-ge-proton-11-1/drive_c/windows/system32/d3d12core.dll
22:18:56 (INFO) Importing bundle to bottle-ge-proton-11-1 registry 
22:18:57 (INFO) Using Wine Registry CLI -- import_bundle 
22:18:57 (WARNING) ntsync requested but unavailable, falling back to fsync 
22:18:57 (INFO) Executing command: /home/user/.local/share/bottles/runners/ge-proton11-1/files/bin/wine reg import /home/user/.local/share/bottles/temp/5e907feb-32c3-4be6-9c7a-b143fb5de8f8.reg 
fsync: up and running.
22:18:58 (INFO) Import bundle result: '' 
22:18:58 (INFO) Installing dependency [d3dx9] in bottle [bottle-ge-proton-11-1]. 
22:18:59 (WARNING) File [d3dx9.tar.xz] already exists in temp, skipping. 
INFO patool: Extracting /home/user/.local/share/bottles/temp/d3dx9.tar.xz ...
INFO patool: Different MIME types detected for /home/user/.local/share/bottles/temp/d3dx9.tar.xz: application/x-xz by file(1), application/x-tar by extension. Preferring application/x-xz.
INFO patool: running '/usr/bin/xz' -c -d -- '/home/user/.local/share/bottles/temp/d3dx9.tar.xz' > '/home/user/.local/share/bottles/temp/d3dx9.tar/d3dx9'
INFO patool: ... /home/user/.local/share/bottles/temp/d3dx9.tar.xz extracted to `/home/user/.local/share/bottles/temp/d3dx9.tar'.
22:19:00 (INFO) File(s) not found in /home/user/.local/share/bottles/temp/d3dx9.tar/d3dx9/win32/ 
22:19:00 (ERROR) Failed to install dependency: Microsoft d3dx9 DLLs from DirectX 9 redistributable 
Traceback (most recent call last):
  File "/nix/store/ixpi772i0hjprzpj0ymhn4xxk6nr552c-bottles-unwrapped-64.1/share/bottles/bottles/frontend/operation.py", line 87, in task_updated_handler
    self._TASK_WIDGETS[task_id].update(subtitle=TaskManager.get(task_id).subtitle)
                                                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
AttributeError: 'NoneType' object has no attribute 'subtitle'
```

### Additional context

_No response_

### System metadata

 user@framework13  ~  nix-shell -p nix-info --run "nix-info -m"                                                                              ✔  6754  23:20:27 
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.39, NixOS, 26.11 (Zokor), 26.11.20260719.241313f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"home-manger, nixos, nixos-hardware"`
 - nixpkgs: `/nix/store/7j1q60m17gf95k3s0gk2qvjqygnp1q36-source`

 user@framework13  ~      

### Notify maintainers

_No response_

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/544576
