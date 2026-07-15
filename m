From: "thomas725" <thomas725@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dendron: fails to load, EROFS: read-only file system, open '/nix/store/...dendron-0.124.0/share/vscode/extensions/dendron.server.log'
Date: Wed, 15 Jul 2026 20:59:17 +0000
Message-ID: <542361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542361
X-GitHub-Login: thomas725
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Dendron extension doesn't load, I can only see the workspace selection but can't create notes anymore.
I see errors like:
> EROFS: read-only file system, open '/nix/store/m24i6zxs4xwa6d0c9dv08bqzzynyymrv-vscode-extension-dendron-dendron-0.124.0/share/vscode/extensions/dendron.server.log'


And:
> DendronError: no engine set

### Steps to reproduce

install dendron by listing the nixpkgs version in the programs.vscodium.profiles.name.extensions array. Codium tries to load it but fails as described

### Expected behaviour

it should work, allowing to open workspaces and create notes

### Screenshots

_No response_

### Relevant log output

```console
[error] [Window] no engine set: DendronError: no engine set
	at get engine (/nix/store/0l4r34n9907vbk59lw3v7bj9p9qx65im-vscode-extension-dendron-dendron-0.124.0/share/vscode/extensions/dendron.dendron/dist/extension.js:8:3267728)
	at /nix/store/0l4r34n9907vbk59lw3v7bj9p9qx65im-vscode-extension-dendron-dendron-0.124.0/share/vscode/extensions/dendron.dendron/dist/extension.js:8:3445547
	at process.processTicksAndRejections (node:internal/process/task_queues:103:5)
	at async a1.provideCodeActions (file:///nix/store/8y1bgcq8l47bqvxzz3qhg904mhgjsdq7-vscodium-1.116.02821/lib/vscode/resources/app/out/vs/workbench/api/node/extensionHostProcess.js:144:138418)

EROFS: read-only file system, open '/nix/store/0l4r34n9907vbk59lw3v7bj9p9qx65im-vscode-extension-dendron-dendron-0.124.0/share/vscode/extensions/dendron.server.log'
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.37, NixOS, 26.05 (Yarara), 26.05.20260704.a50de1b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/dglci4hwjqyasa8lkl7ppljmv5aw1viz-source`

### Notify maintainers

@hexadecimalDinosaur

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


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
GitHub: https://github.com/NixOS/nixpkgs/issues/542361
