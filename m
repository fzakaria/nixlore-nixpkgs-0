From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: autopsy: config file syntax error due to CR-LF
Date: Thu, 30 Apr 2026 00:18:00 +0000
Message-ID: <514909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514909
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Lauching autopsy fails due to CRLF parsing issues in `etc/autopsy.conf`. Autopsy doesn't seem to be capable of parsing the CR.

### Steps to reproduce

run `autopsy`

### Expected behaviour

No CR char in config file

### Screenshots

_No response_

### Relevant log output

```console
/nix/store/bn4qfsh9bcfjv525s9fa93vcxyf8qmyl-autopsy-4.22.1/bin/../etc/autopsy.conf: line 18: $'\r': command not found
/nix/store/bn4qfsh9bcfjv525s9fa93vcxyf8qmyl-autopsy-4.22.1/bin/../etc/autopsy.conf: line 56: $'\r': command not found
/nix/store/bn4qfsh9bcfjv525s9fa93vcxyf8qmyl-autopsy-4.22.1/bin/../etc/autopsy.conf: line 59: $'\r': command not found
/nix/store/bn4qfsh9bcfjv525s9fa93vcxyf8qmyl-autopsy-4.22.1/bin/../etc/autopsy.conf: line 64: $'\r': command not found
/nix/store/bn4qfsh9bcfjv525s9fa93vcxyf8qmyl-autopsy-4.22.1/bin/../etc/autopsy.conf: line 66: $'\r': command not found
Detected KDE; adding awt.useSystemAAFontSettings=on
 specified to --add-exportsL-UNNAMED
2026-04-29T23:58:54.614816400Z main ERROR Log4j API could not find a logging provider.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.81, NixOS, 25.11 (Xantusia), 25.11.20260413.7e495b7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.4`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/74cc2id747d3rgf9hg4d6ip1xqf6p88h-source`

### Notify maintainers


@zebreus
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
GitHub: https://github.com/NixOS/nixpkgs/issues/514909
