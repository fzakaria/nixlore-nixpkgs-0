From: "hirnschmalz" <hirnschmalz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: roon-server: in-app update does not work
Date: Tue, 24 Feb 2026 13:07:26 +0000
Message-ID: <493656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493656
X-GitHub-Login: hirnschmalz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

The roon app always shows a message if a new version is available. The in-app update process fails with the following log message

```
Error: [appupdater] While installing update: System.ArgumentException: Executable 'tar' doesn't exist
```

The `tar` binary is available

```bash
$ which tar
/run/current-system/sw/bin/tar
```



### Steps to reproduce

* enable the `nixos-server` package
* start the e.g. iOS app
* click **Update now**

### Expected behaviour

Update should be installed

### Screenshots

_No response_

### Relevant log output

```console
Error: [appupdater] While installing update: System.ArgumentException: Executable 'tar' doesn't exist
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.62, NixOS, 25.11 (Xantusia), 25.11.1734.c8cfcd6ccd42`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/cyhkpcc06gv501j5780x3spgwk5d8blw-nixos-25.11/nixos`

### Notify maintainers


@lovesegfault  @Steell @Ramblurr 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/493656
