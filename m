From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-info: Takes over several minutes to run
Date: Sat, 26 Sep 2026 08:16:19 +0000
Message-ID: <567087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/567087
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

This command used to be fast, but running it today, on a machine with a load of less than 1, it takes extremely long to run - see logs below.

### Steps to reproduce

Run `nix-info --markdown`.

### Expected behaviour

Should finish as fast as earlier versions, in about 1 second.

### Screenshots

_No response_

### Relevant log output

```console
❯ date; nix-info --markdown | ts
Sat 26 Sep 2026 10:08:47 CEST
Sep 26 10:08:47  - system: `"x86_64-linux"`
Sep 26 10:08:47  - host os: `Linux 6.18.53, NixOS, 26.11 (Zokor), 26.11.20260923.4975466`
Sep 26 10:11:04  - multi-user?: `yes`
Sep 26 10:15:34  - sandbox: `yes`
Sep 26 10:15:34  - version: `nix-env (Nix) 2.34.8`
Sep 26 10:15:34  - channels(root): `""`
Sep 26 10:15:34  - nixpkgs: `/nix/store/398fqjqkp383m7pyla9nxpi1is5vzywh-source`
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.53, NixOS, 26.11 (Zokor), 26.11.20260923.4975466`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `""`
 - nixpkgs: `/nix/store/398fqjqkp383m7pyla9nxpi1is5vzywh-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/567087
