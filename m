From: "whymusticode" <whymusticode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: vscode-extensions.anthropic.claude-code
Date: Sat, 20 Dec 2025 18:00:29 +0000
Message-ID: <472771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472771
X-GitHub-Login: whymusticode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

add the package to vscode, e.g. 
environment.systemPackages = with pkgs; [
  (vscode-with-extensions.override {
  vscode = vscodium;
  vscodeExtensions = [
    vscode-extensions.anthropic.claude-code
  ];
})
]

in configuration.nix 

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: hash mismatch in fixed-output derivation '/nix/store/4lymf8ys4y3s49ik02r2n6k8r37w3w1k-anthropic-claude-code.vsix.drv':
         specified: sha256-JmhdWX0ukTjb45dydLmKF1UAX1RMc89izgvuMtmdiUI=
            got:    sha256-/l45YL2RIviJw55lrbXJYKzGogClFXqznGhxiUex1qk=
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.1, NixOS, 26.05 (Yarara), 26.05.20251219.7d853e5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/xav32kq6jdxzrk7n8wyhvscny0n8gh05-nixos/nixos`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/472771
