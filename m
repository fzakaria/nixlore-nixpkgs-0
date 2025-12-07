From: "andrew222651" <andrew222651@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pavucontrol: symbol lookup error
Date: Sun, 07 Dec 2025 09:54:06 +0000
Message-ID: <468644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468644
X-GitHub-Login: andrew222651
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

run `pavucontrol`, output:
`pavucontrol: symbol lookup error: /nix/store/m5sbng7q9bdcmcqaci0nfcxzsm1x37qz-glibmm-2.86.0/lib/libglibmm-2.68.so.1: undefined symbol: g_date_get_week_of_year` and exit code 127

it worked in 25.05

### Steps to reproduce

run `pavucontrol`

### Expected behaviour

GUI runs as normal

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.47, NixOS, 25.11 (Xantusia), 25.11.941.c97c47f2bac4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11, unstable"`
 - nixpkgs: `/nix/store/p3znwywazg134amv3if13prh512ncz0b-nixos-25.11/nixos`
```

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/468644
