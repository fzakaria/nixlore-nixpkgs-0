From: "sigasigasiga" <sigasigasiga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: github-copilot-cli: broken keychain support
Date: Tue, 05 May 2026 14:58:46 +0000
Message-ID: <516899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516899
X-GitHub-Login: sigasigasiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

After `/login`, this message is shown to the user:
```
 The system vault (keychain, keyring, password manager, etc.) is not available. You may need to install one.
 Would you like to store the token in the plain text config file instead?
```

### Steps to reproduce

```nix
services.gnome.gnome-keyring.enable = true;
environment.systemPackages = with pkgs; [
  github-copilot-cli
  libsecret
]
```

### Expected behaviour

The error message is not shown and the credentials are stored in the GNOME Keyring

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.3, NixOS, 26.05 (Yarara), 26.05.20260430.15f4ee4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.6`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/wjfxdzblindbl9sp2hbwhi4iyh5jh348-source`

### Notify maintainers

@dbreyfogle 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/516899
