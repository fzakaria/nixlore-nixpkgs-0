From: "StrawbDevEmma" <StrawbDevEmma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rpcs3: error loading libwolfssl
Date: Fri, 08 May 2026 22:44:56 +0000
Message-ID: <518208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518208
X-GitHub-Login: StrawbDevEmma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

since the recent update to use the vendored version of wolfssl rpcs3 fails to start with the error: `rpcs3: error while loading shared libraries: libwolfssl.so.44: cannot open shared object file: No such file or directory`

### Steps to reproduce

- build rpcs3 post Commit ebb0131
- attempt to launch rpcs3

### Expected behaviour

rpcs3 launches normally

### Screenshots

_No response_

### Relevant log output

```console
~ ❯❯❯ rpcs3                                                                                                                                                                            
rpcs3: error while loading shared libraries: libwolfssl.so.44: cannot open shared object file: No such file or directory
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.3-zen1, NixOS, 26.05 (Yarara), 26.05.20260505.549bd84`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/h9wn92hv33sizprch7fcp16lfs1k3w5j-source`

### Notify maintainers

@ilian 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/518208
