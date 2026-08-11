From: "xenisa" <xenisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: z-library-desktop: fails to connect over tor
Date: Tue, 11 Aug 2026 23:51:34 +0000
Message-ID: <551679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/551679
X-GitHub-Login: xenisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Doesn't connect to tor, Necessary files don't exist.

### Steps to reproduce

1. open z-library-desktop
2. press the gear icon in top right corner
3. select tor network
4. close app
5. launch Z-library from terminal
6. Get "Connection to Z-Library failed"
7. Below is two of the errors that are posted to terminal
```
ERROR: ld.so: object '/nix/store/qj5h5fg7hp6d1mljryvvqwwchbg0zzwy-electron-unwrapped-41.9.1/libexec/electron/resources/proxies/torProxy/tor/libevent-2.1.so.7' from LD_PRELOAD cannot be preloaded (cannot open shared object file): ignored.
Error: ENOENT: no such file or directory, open '/nix/store/qj5h5fg7hp6d1mljryvvqwwchbg0zzwy-electron-unwrapped-41.9.1/libexec/electron/resources/proxies/torProxy/configs/torrc_template'
```

### Expected behaviour

works

### Screenshots

_No response_

### Relevant log output

```console
Error: ENOENT: no such file or directory, open '/nix/store/qj5h5fg7hp6d1mljryvvqwwchbg0zzwy-electron-unwrapped-41.9.1/libexec/electron/resources/proxies/torProxy/configs/torrc_template'
ERROR: ld.so: object '/nix/store/qj5h5fg7hp6d1mljryvvqwwchbg0zzwy-electron-unwrapped-41.9.1/libexec/electron/resources/proxies/torProxy/tor/libevent-2.1.so.7' from LD_PRELOAD cannot be preloaded (cannot open shared object file): ignored.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.6, NixOS, 26.05 (Yarara), 26.05.7376.fcb8fcd6bf2d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/a4nh8zzwmc645miafncpl7hnfz4ncnd9-nixos-26.05/nixos`

### Notify maintainers

@UlyssesZh 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/551679
