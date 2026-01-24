From: "neilg" <neilg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: vscode-extensions.anthropic.claude-code
Date: Sat, 24 Jan 2026 17:27:17 +0000
Message-ID: <483409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483409
X-GitHub-Login: neilg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

run `NIXPKGS_ALLOW_UNFREE=1 nix-shell -p vscode-extensions.anthropic.claude-code`

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: hash mismatch in fixed-output derivation '/nix/store/gar1rprir34ysdmq5y0rrv96qr144z3r-anthropic-claude-code.vsix.drv':
        likely URL: (unknown)
         specified: sha256-zqCILYNwBudsEv7+7ZV1YQoPJi30kj5w8suXqAPKORo=
            got:    sha256-WYl3XezAaasLvMVwbVE/+WwwYJHk8BD7rQBXwdPXe8c=
error: 1 dependencies of derivation '/nix/store/cq0y1g52i87aq7di0xg4259cdkyyqgyj-vscode-extension-anthropic-claude-code-2.1.11.drv' failed to build
```

### Additional context

I don't know what's happening with hydra. At https://hydra.nixos.org/job/nixos/release-25.11/nixpkgs.vscode-extensions.anthropic.claude-code it says 

> This job is not a member of the [latest evaluation](https://hydra.nixos.org/jobset/nixos/release-25.11/evals) of its jobset. This means it was removed or had an evaluation error.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.6, NixOS, 26.05 (Yarara), 26.05.20260121.88d3861`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/neil/.config/nix/nix.conf:/nix/store/gmid1yk72fv5f5fs89czrp79aybs6fxb-stylix-kde-config/nix/nix.conf:/home/neil/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/neil/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/neil/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/neil/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/hz1f5nibclwljprc90zjb8rk42hjmh2z-lix-2.93.3/share`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/etc/nixpkgs`

### Notify maintainers

@xiaoxiangmoe 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/483409
