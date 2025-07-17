From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: netexec: ModuleNotFoundError: No module named 'impacket.examples.regsecrets'
Date: Thu, 17 Jul 2025 18:51:59 +0000
Message-ID: <426175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426175
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug
```
netexec smb <IP-address>
```
generates the error:
```
ModuleNotFoundError: No module named 'impacket.examples.regsecrets'
```
### Steps to reproduce

Run:
```
netexec smb 127.0.0.1
```
### Expected behaviour

No module error.

### Screenshots

_No response_

### Relevant log output
```console
Traceback (most recent call last):
  File "/nix/store/3bzjgmrnvm5yjqb0wbmdngf6qjnkf242-netexec-1.4.0/bin/.netexec-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
  File "/nix/store/3bzjgmrnvm5yjqb0wbmdngf6qjnkf242-netexec-1.4.0/lib/python3.12/site-packages/nxc/netexec.py", line 144, in main
    protocol_object = getattr(p_loader.load_protocol(protocol_path), args.protocol)
                              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3bzjgmrnvm5yjqb0wbmdngf6qjnkf242-netexec-1.4.0/lib/python3.12/site-packages/nxc/loaders/protocolloader.py", line 16, in load_protocol
    loader.exec_module(protocol)
  File "<frozen importlib._bootstrap_external>", line 999, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/3bzjgmrnvm5yjqb0wbmdngf6qjnkf242-netexec-1.4.0/lib/python3.12/site-packages/nxc/protocols/smb.py", line 15, in <module>
    from impacket.examples.regsecrets import (
ModuleNotFoundError: No module named 'impacket.examples.regsecrets'
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.37, NixOS, 25.11 (Xantusia), 25.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/nix/store/m305283ray2vnd2n01q228lb718kykh2-nixos/nixos`

### Notify maintainers

@vncsb
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/426175
