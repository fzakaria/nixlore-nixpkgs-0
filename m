From: "XDuskAshes" <XDuskAshes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OpenASAR: Discord doesn't launch with it
Date: Sat, 16 May 2026 18:19:57 +0000
Message-ID: <521044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/521044
X-GitHub-Login: XDuskAshes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When trying to launch Discord with OpenASAR enabled, I get stuck on the installing updates screen, which displays "13 OF 12".

https://github.com/user-attachments/assets/8f1cf4c7-9d28-4560-b2b5-93d3dd91ccb6

As displayed in the screenshot, launching it in the terminal ends up with this lovely line:
```
[OpenAsar > Modules] Finished discord_desktop_core@undefined
[OpenAsar > Modules] Checking
(node:38110) UnhandledPromiseRejectionWarning: SyntaxError: Unexpected token 'e', "error code: 1015" is not valid JSON
    at JSON.parse (<anonymous>)
    at checkModules (/nix/store/nf2vag42z9hphgk1vyz554qrswbnysp8-discord-1.0.137/opt/Discord/resources/_app.asar/updater/moduleUpdater.js:1:2402)
    at process.processTicksAndRejections (node:internal/process/task_queues:105:5)
    at async Promise.all (index 0)
    at async exports.checkForUpdates (/nix/store/nf2vag42z9hphgk1vyz554qrswbnysp8-discord-1.0.137/opt/Discord/resources/_app.asar/updater/moduleUpdater.js:1:4929)
(node:38110) UnhandledPromiseRejectionWarning: Unhandled promise rejection. This error originated either by throwing inside of an async function without a catch block, or by rejecting a promise which was not handled with .catch(). To terminate the node process on unhandled promise rejection, use the CLI flag `--unhandled-rejections=strict` (see https://nodejs.org/api/cli.html#cli_unhandled_rejections_mode). (rejection id: 17)
```
### Steps to reproduce

1. Install or get Discord using the `withOpenASAR` override as `true`.
2. Run Discord.
3. See error.

### Expected behaviour

Discord launches without issue.

### Screenshots

See: Describe the bug

### Relevant log output
```console
See: Describe the bug
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.7-zen2, NixOS, 26.05 (Yarara), 26.05.20260515.d233902`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/77dbgds155bbz3vd3qywq1sii07i5ljs-source`

### Notify maintainers

@Scrumplex @jopejoe1

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/521044
