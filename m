From: "alembiq" <alembiq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: morgen: GPU access not allowed
Date: Tue, 07 Apr 2026 06:19:12 +0000
Message-ID: <507495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507495
X-GitHub-Login: alembiq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

when starting morgen it hangs up

### Steps to reproduce
```bash
morgen
```
### Expected behaviour

app running

### Screenshots

_No response_

### Relevant log output
```console
Running initial setup routines
Setting up the user data path...
Loading as Main process
Starting with argv ["/nix/store/g688ki2y79k3hjidi14kp1hgg57ya0a0-electron-unwrapped-41.0.2/libexec/electron/electron","--ozone-platform-hint=auto","--enable-features=WaylandWindowDecorations,WebRTCPipeWireCapturer","--enable-wayland-ime=true","/nix/store/lll29f2yc3q2b5s4aabqmrq652bf9186-morgen-4.0.4/opt/Morgen/resources/app.asar"]
Initialize sentry
Running mode: production
This error originated either by throwing inside of an async function without a catch block, or by rejecting a promise which was not handled with .catch(). The promise rejected with the reason:
Error: GPU access not allowed. Reason: GPU access is disabled in chrome://settings.
    at Object.processEvent (/nix/store/lll29f2yc3q2b5s4aabqmrq652bf9186-morgen-4.0.4/opt/Morgen/resources/app.asar/dist/main.js:39:2229)
    at Object.assign.id (/nix/store/lll29f2yc3q2b5s4aabqmrq652bf9186-morgen-4.0.4/opt/Morgen/resources/app.asar/dist/main.js:20:988732)
    at a$ (/nix/store/lll29f2yc3q2b5s4aabqmrq652bf9186-morgen-4.0.4/opt/Morgen/resources/app.asar/dist/main.js:30:6357)
    at runNextTicks (node:internal/process/task_queues:65:5)
    at process.processImmediate (node:internal/timers:472:9)
    at async Immediate.<anonymous> (/nix/store/lll29f2yc3q2b5s4aabqmrq652bf9186-morgen-4.0.4/opt/Morgen/resources/app.asar/dist/main.js:38:485)
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.20, NixOS, 26.05 (Yarara), 26.05.20260405.68d8aa3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3+1`
 - nixpkgs: `/nix/store/gay80fqbpm2wakbsyd4in44gx0cwx3h5-source`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/507495
