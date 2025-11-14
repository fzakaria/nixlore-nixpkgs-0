From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: electron_39
Date: Fri, 14 Nov 2025 21:38:28 +0000
Message-ID: <461712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461712
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

build `electron_39` on `master`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/313316965

### Relevant log output

```console
Step 3: Applying local patches...
patching file index.d.ts
patching file node_modules/lit-html/lit-html.js
patching file node_modules/@types/chai/index.d.ts
patching file node_modules/@types/trusted-types/index.d.ts
patching file node_modules/typescript/lib/lib.dom.d.ts
Hunk #1 succeeded at 8259 (offset 547 lines).
Hunk #2 succeeded at 13063 (offset 968 lines).
Hunk #3 succeeded at 22511 (offset 1479 lines).
patching file node_modules/ts-poet/build/Code.js
ERROR at //BUILD.gn:1158:9: Unable to load "/build/src/third_party/blink/web_tests/BUILD.gn".
        "//third_party/blink/web_tests:wpt_tests",
        ^----------------------------------------
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.7, NixOS, 25.11 (Xantusia), 25.11pre-41228b7161`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/leona/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/leona/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/leona/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/leona/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/q6h04ydnb1fri7jrm9dfq67y4a3f4l2f-lix-2.93.3/share`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@TomaSajt @yayayayaka @teutat3s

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
GitHub: https://github.com/NixOS/nixpkgs/issues/461712
