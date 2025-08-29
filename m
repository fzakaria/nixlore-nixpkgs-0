From: "b-eyselein" <b-eyselein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rocmPackages.amdsmi: couldn't import 'amdsmi related scripts'
Date: Fri, 29 Aug 2025 09:20:51 +0000
Message-ID: <438188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438188
X-GitHub-Login: b-eyselein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

When running `amd-smi`, there seems to be a path related import error:

```
Still couldn't import 'amdsmi related scripts'. Make sure it's installed in /nix/store/bfc7ybb7f034gh9p9ryprxcpldyrr7gy-amdsmi-6.3.3/libexec/amdsmi_cli/../libexec/amdsmi_cli
```

The scripts (Python files) are found in `/nix/store/bfc7ybb7f034gh9p9ryprxcpldyrr7gy-amdsmi-6.3.3/libexec/amdsmi_cli`. I don't know where the additional `/../libexec/amdsmi_cli` comes from...

Running rocm-smi works, though.

### Steps to reproduce

Install `rocmPackages.amdsmi` and run `amd-smi`

```bash
nix-shell -p rocmPackages.rocm-smi rocmPackages.amdsmi
```

### Expected behaviour

No error should be displayed

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.3, NixOS, 25.05 (Warbler), 25.05.20250826.4e7667a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `""`
 - nixpkgs: `/nix/store/7swmjsxz9m2gamk8q5m0m2byb2gq35v5-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/438188
