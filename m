From: "Nuclear-Squid" <Nuclear-Squid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ltspice: fails to startup, module not found for forward 'cryptbase.SystemFunction036'
Date: Wed, 08 Jul 2026 12:45:21 +0000
Message-ID: <539593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539593
X-GitHub-Login: Nuclear-Squid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

ltspice fails to startup and leaves error logs about a missing module.

### Steps to reproduce

run `NIXPKGS_ALLOW_UNFREE=1 nix run --impure -I nixpkgs=flake:github/NixOS/nixos-unstable/ nixpkgs#ltspice`

### Expected behaviour

ltspice should startup with it’s GUI

### Screenshots

_No response_

### Relevant log output

```console
012c:err:module:find_forwarded_export module not found for forward 'cryptbase.SystemFunction036' used by L"C:\\windows\\system32\\advapi32.dll"
012c:err:module:find_forwarded_export module not found for forward 'cryptbase.SystemFunction036' used by L"C:\\windows\\system32\\advapi32.dll"
012c:err:module:find_forwarded_export module not found for forward 'cryptbase.SystemFunction036' used by L"C:\\windows\\system32\\advapi32.dll"
012c:err:module:find_forwarded_export module not found for forward 'cryptbase.SystemFunction036' used by L"C:\\windows\\system32\\advapi32.dll"
012c:err:seh:NtRaiseException Unhandled exception code c0000409 flags 1 addr 0x1410181ad
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.12-zen1, NixOS, 26.05 (Yarara), 26.05.20260623.667d5cf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"home-manager-24.11.tar.gz, nixos-25.11, nixos-old-stable-25.05, nixos-unstable"`
 - nixpkgs: `/nix/store/7isc1kmi35qlsqxb201hagr4zy9mkifw-source`

### Notify maintainers

@zimward 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/539593
