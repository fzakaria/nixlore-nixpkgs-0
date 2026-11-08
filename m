From: "OscarLezcano" <OscarLezcano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: vscode
Date: Sun, 08 Nov 2026 22:09:18 +0000
Message-ID: <585142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/585142
X-GitHub-Login: OscarLezcano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Steps to reproduce

run `nix-shell -p vscode`

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
cheemstos@nixos ~> nix-shell -p vscode
this derivation will be built:
  /nix/store/x603hg3zg3ykd2ryfspax3padbj091da-vscode-1.144.0.drv
building '/nix/store/x603hg3zg3ykd2ryfspax3padbj091da-vscode-1.144.0.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/nddxnzrjcnlyx5d414506qnq0da0xqb9-VSCode_1.144.0_linux-x64.tar.gz
source root is VSCode-linux-x64
setting SOURCE_DATE_EPOCH to timestamp 1793133762 of file "VSCode-linux-x64/bin/copilot-shim/copilot"
Running phase: patchPhase
rm: cannot remove 'resources/app/node_modules/@vscode/ripgrep/bin/rg': No such file or directory
error: Cannot build '/nix/store/x603hg3zg3ykd2ryfspax3padbj091da-vscode-1.144.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/prwf3iz17l8cf4yvz7c20g13689dilhq-vscode-1.144.0
       Last 6 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/nddxnzrjcnlyx5d414506qnq0da0xqb9-VSCode_1.144.0_linux-x64.tar.gz
       > source root is VSCode-linux-x64
       > setting SOURCE_DATE_EPOCH to timestamp 1793133762 of file "VSCode-linux-x64/bin/copilot-shim/copilot"
       > Running phase: patchPhase
       > rm: cannot remove 'resources/app/node_modules/@vscode/ripgrep/bin/rg': No such file or directory
       For full logs, run:
         nix log /nix/store/x603hg3zg3ykd2ryfspax3padbj091da-vscode-1.144.0.drv
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.60, NixOS, 26.05 (Yarara), 26.05.13446.7dcdd87373d7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"home-manager-26.05.tar.gz, nixos-26.05"`
 - nixpkgs: `/nix/store/9r2w1lv36llxs98gk60a9lw8s6qvgpdr-nixos-26.05/nixos`

### Notify maintainers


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
GitHub: https://github.com/NixOS/nixpkgs/issues/585142
