From: "vaxerski" <vaxerski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ATLauncher: networking is completely broken
Date: Tue, 30 Jun 2026 09:41:36 +0000
Message-ID: <536972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536972
X-GitHub-Login: vaxerski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

The nixpkgs ATLauncher package is completely broken, making it pretty much unusable.

Every network-related page is broken, news, installing new packs, etc. and spits http 403 errors in the console.

When running the official jar from GH releases, it all works just fine. I made my own wrapper to simply launch that jar and it's all good.

It's probably fixable by not building AT from source in the nixpkgs package, but I'm new to nix.

### Steps to reproduce

- Add `atlauncher` to nix config
- Launch atlauncher
- Go to the news tab
- Empty, console spits HTTP 403 errors

### Expected behaviour

News tab populated, no http errors.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

#396123 described this issue in the past, it's present again. Verified with @fufexan on a different machine and network, it's not isolated to my system.

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.1, NixOS, 26.11 (Zokor), 26.11.20260626.e73de5b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/kfs4nfy1705ksbn0gv15ls921cc90h2z-source`
```

### Notify maintainers

@GetPsyched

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
GitHub: https://github.com/NixOS/nixpkgs/issues/536972
