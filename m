From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: obsidian: Window is empty
Date: Sun, 25 Oct 2026 20:29:53 +0000
Message-ID: <578970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578970
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

After upgrading from nixpkgs fe13242281a67641c0102cdb1087f0ebe586c7df to 3ec636362e1816bc2f0888fa0fa2c69f1bc9e504, Obsidian now doesn't render anything.

### Steps to reproduce

Run Obsidian.

### Minimal reproducer
```nix

```
### Expected behaviour

No warnings during startup, and should render normally.

### Screenshots

Terminal on the left, Obsidian window on the right:

https://github.com/user-attachments/assets/728b31d5-9d5f-4852-91b4-62fdbd1dc622

### Relevant log output
```console
❯ obsidian
Updates disabled.
2026-10-25 20:27:39 Loaded main app package /nix/store/a9qx5asyi5j9b9avp9vqwgamkxhbqf57-obsidian-1.14.5/share/obsidian/obsidian.asar
(node:280432) UnhandledPromiseRejectionWarning: TypeError: Cannot read properties of undefined (reading 'defineProperty')
    at ./lib/renderer/api/web-frame.ts (node:electron/js2c/renderer_init:2:11478)
    at __webpack_require__ (node:electron/js2c/renderer_init:2:33895)
    at loader (node:electron/js2c/renderer_init:2:10382)
    at Object.webFrame (node:electron/js2c/renderer_init:2:1056)
    at node:electron/js2c/renderer_init:2:19921
    at IpcRendererInternal.<anonymous> (node:electron/js2c/renderer_init:2:14503)
    at IpcRendererInternal.emit (node:events:514:28)
    at Object.onMessage (node:electron/js2c/renderer_init:2:13588)
(Use `electron --trace-warnings ...` to show where the warning was created)
(node:280432) UnhandledPromiseRejectionWarning: Unhandled promise rejection. This error originated either by throwing inside of an async function without a catch block, or by rejecting a promise which was not handled with .catch(). To terminate the node process on unhandled promise rejection, use the CLI flag `--unhandled-rejections=strict` (see https://nodejs.org/api/cli.html#cli_unhandled_rejections_mode). (rejection id: 1)
(node:280432) UnhandledPromiseRejectionWarning: TypeError: i.webFrame[t] is not a function
    at node:electron/js2c/renderer_init:2:19932
    at IpcRendererInternal.<anonymous> (node:electron/js2c/renderer_init:2:14503)
    at IpcRendererInternal.emit (node:events:514:28)
    at Object.onMessage (node:electron/js2c/renderer_init:2:13588)
(node:280432) UnhandledPromiseRejectionWarning: Unhandled promise rejection. This error originated either by throwing inside of an async function without a catch block, or by rejecting a promise which was not handled with .catch(). To terminate the node process on unhandled promise rejection, use the CLI flag `--unhandled-rejections=strict` (see https://nodejs.org/api/cli.html#cli_unhandled_rejections_mode). (rejection id: 2)
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.58, NixOS, 26.11 (Zokor), 26.11.20261023.3ec6363`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/6nwzgfvznah5rg192x0hnl5ykchdgi59-source`

### Notify maintainers

@ConradMearns @zaninime @kashw2 @w-lfchen @Prince213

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
GitHub: https://github.com/NixOS/nixpkgs/issues/578970
