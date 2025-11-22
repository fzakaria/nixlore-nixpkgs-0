From: "filiptrplan" <filiptrplan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/sunshine: sunshine cannot launch any app
Date: Sat, 22 Nov 2025 12:52:08 +0000
Message-ID: <463989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463989
X-GitHub-Login: filiptrplan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Sunshine desktop streaming works as expected, but it cannot launch any apps. If I try to launch steam, lutris, etc., it just does to the desktop.

My config:

```nix
  services.sunshine = {
    enable = true;
    autoStart = true;
    capSysAdmin = true;
  };
```

### Steps to reproduce

1. Add an application to Sunshine
2. Attempt to run the application

### Expected behaviour

The app should start along with the stream.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.4, NixOS, 25.05 (Warbler), 25.05.20251114.7312eaa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/1ciwk7j296n62l46b67mnwnvzn6ylq9a-source`

### Notify maintainers

@devusb 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/463989
