From: "thiemo-taken" <thiemo-taken@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode-extensions.anthropic.claude-code: Missing dependency to node.js
Date: Mon, 30 Mar 2026 20:49:16 +0000
Message-ID: <505098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505098
X-GitHub-Login: thiemo-taken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Hi

I believe, the package is missing a dependency to node.js. While it installed for me, Claude did not work. I noticed
`2026-03-30 22:17:01.618 [info] Launching Claude on channel: vw56iuon4h
2026-03-30 22:17:01.624 [info] Received message from webview: {"type":"interrupt_claude","channelId":"5x3azpfg1jr"}
2026-03-30 22:17:01.674 [info] Closing Claude on channel: vw56iuon4h
2026-03-30 22:17:01.674 [error] Error spawning Claude (on channel vw56iuon4h): Error: Claude Code requires Node.js version 18 or higher to be installed.
2026-03-30 22:17:01.674 [warning] Channel not found: 5x3azpfg1jr`

I manually added nodejs_22 to my installation, and now it works.

Cheers

Thiemo

### Steps to reproduce

Install the package without explicit installation of nodejs_*

### Expected behaviour

The extension installation works out of the box without explicitly adding packages.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.73, NixOS, 25.11 (Xantusia), 25.11.6220.6d41bc27aaf7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/p9mb6vrjdv8sjn368z21j1l8rm84fw2a-nixos-25.11/nixos`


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
GitHub: https://github.com/NixOS/nixpkgs/issues/505098
