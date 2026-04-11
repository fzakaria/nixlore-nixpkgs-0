From: "saltrocks" <saltrocks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rclone-ui
Date: Sat, 11 Apr 2026 11:33:06 +0000
Message-ID: <508943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508943
X-GitHub-Login: saltrocks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

```
nix-shell -p rclone-ui
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/326205385

### Relevant log output

```console
error: no matching package found
searched package name: `tao-macros`
perhaps you meant:      gtk3-macros, tauri-macros, time-macros, ...
location searched: directory source `/build/rclone-ui-3.5.0-vendor/source-registry-0` (which is replacing registry `crates-io`)
required by package `wry v0.53.5`
    ... which satisfies dependency `wry = "^0.53.4"` (locked to 0.53.5) of package `tauri-runtime-wry v2.9.3`
    ... which satisfies dependency `tauri-runtime-wry = "^2.9.3"` (locked to 2.9.3) of package `tauri v2.9.5`
    ... which satisfies dependency `tauri = "^2.9.2"` (locked to 2.9.5) of package `rclone-ui v3.5.0 (/build/source/src-tauri)`
As a reminder, you're using offline mode (--offline) which can sometimes cause surprising resolution failures, if this error is too confusing you may wish to retry without `--offline`.
       Error failed to build app: failed to build app
```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.18.21, NixOS, 26.05 (Yarara), 26.05.20260409.4c1018d`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.31.4`
- nixpkgs: `/nix/store/anvdcc2arw7kqrvwnidvhw6ypkkvws68-source`


### Notify maintainers

@genga898 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/508943
