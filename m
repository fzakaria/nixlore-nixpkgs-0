From: "NikoPit" <NikoPit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: maple-mono: doesnt build
Date: Mon, 26 Jan 2026 07:20:51 +0000
Message-ID: <483893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483893
X-GitHub-Login: NikoPit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The system fails to build when adding `maple-mono` to the fonts

### Steps to reproduce

1. Install maple-mono with ```
{
  fonts = {
    packages = with pkgs; [
      maple-mono
    ];
  };
} 
2. rebuild your system

### Expected behaviour

the system should build normally

### Screenshots

_No response_

### Relevant log output

```console
error: A definition for option `fonts.packages."[definition 1-entry 3]"' is not of type `absolute path'. Definition values:
       - In `/nix/store/jmay4gb9xm221611vxr7abhwgffhwmvj-source/os/fonts.nix':
           {
             CN = <derivation MapleMono-CN-7.9>;
             CN-unhinted = <derivation MapleMono-CN-unhinted-7.9>;
             NF = <derivation MapleMono-NF-7.9>;
             NF-CN = <derivation MapleMono-NF-CN-7.9>;
           ...
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.6, NixOS, 26.05 (Yarara), 26.05.20260123.c5296fd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/8hx8jwa24q6rkzhca9iqy5ckk9rbphi1-source`

### Notify maintainers

@oluceps 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/483893
