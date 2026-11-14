From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rustaceanvim
Date: Sat, 14 Nov 2026 22:16:57 +0000
Message-ID: <588378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/588378
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Hit a race condition, I think 🫠 it built for me after several retries

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/353392686

### Relevant log output
```console
Error → spec/integration/lsp_spec.lua @ 246
RustLsp commands setup
spec/integration/lsp_spec.lua:109: rust-analyzer did not finish initializing the workspace

stack traceback:
	spec/integration/lsp_spec.lua:109: in function 'start_client'
	spec/integration/lsp_spec.lua:247: in function <spec/integration/lsp_spec.lua:246>


Error → spec/integration/lsp_spec.lua @ 250
RustLsp commands teardown
spec/integration/lsp_spec.lua:126: Invalid 'buf': Expected Lua number

stack traceback:
	spec/integration/lsp_spec.lua:126: in function 'stop_client'
	spec/integration/lsp_spec.lua:251: in function <spec/integration/lsp_spec.lua:250>


Error → spec/integration/lsp_spec.lua @ 844
RustAnalyzer commands setup
spec/integration/lsp_spec.lua:94: Vim:E95: Buffer with this name already exists

stack traceback:
	spec/integration/lsp_spec.lua:94: in function 'start_client'
	spec/integration/lsp_spec.lua:845: in function <spec/integration/lsp_spec.lua:844>


Error → spec/integration/lsp_spec.lua @ 848
RustAnalyzer commands teardown
spec/integration/lsp_spec.lua:126: Invalid 'buf': Expected Lua number

stack traceback:
	spec/integration/lsp_spec.lua:126: in function 'stop_client'
	spec/integration/lsp_spec.lua:849: in function <spec/integration/lsp_spec.lua:848>

E5113: Lua chunk: [NULL]
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 27.2.0, macOS 27.2.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: aarch64-darwin
Additional system types:
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/ash/.config/nix/nix.conf:/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/4dw2mganmnsxy31wyjll1vrn3gp5x345-lix-2.95.2/share`
 - nixpkgs: `/nix/store/r11n5gilgy5yslmy08hzb890y10wgm1g-source`

### Notify maintainers

@mrcjkb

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
GitHub: https://github.com/NixOS/nixpkgs/issues/588378
