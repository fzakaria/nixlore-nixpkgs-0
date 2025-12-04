From: "roman-16" <roman-16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: opencode: Cannot find module '@parcel/watcher-linux-x64-glibc'
Date: Thu, 04 Dec 2025 15:14:48 +0000
Message-ID: <467848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467848
X-GitHub-Login: roman-16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

If you use a plugin which uses the `file.watcher.updated` event type, it won't work. `file.watcher.updated` depends on a library called `@parcel/watcher-linux-x64-glibc` which isn't part of the package.

Cannot find module '@parcel/watcher-linux-x64-glibc' from '/nix/store/rnb9xjv8b7r2ga0azbg9f9kgbms1vym2-opencode-1.0.119/lib/opencode/dist/index.js'

### Steps to reproduce

Have a plugin defined which uses `file.watcher.updated`.
Run `opencode run --print-logs --log-level WARN "Hi"`

### Expected behaviour

No error is thrown.

### Screenshots

_No response_

### Relevant log output

```console
➜ opencode run --print-logs --log-level WARN "Hi"
ERROR 2025-12-04T14:56:52 +186ms service=acp-command promise={} reason={"name":"ResolveMessage","position":null,"message":"Cannot find module '@parcel/watcher-linux-x64-glibc' from '/nix/store/rnb9xjv8b7r2ga0azbg9f9kgbms1vym2-opencode-1.0.119/lib/opencode/dist/index.js'","level":"error","specifier":"@parcel/watcher-linux-x64-glibc","importKind":"require-call","referrer":"/nix/store/rnb9xjv8b7r2ga0azbg9f9kgbms1vym2-opencode-1.0.119/lib/opencode/dist/index.js"} Unhandled rejection
ERROR 2025-12-04T14:56:52 +0ms service=default e={"name":"ResolveMessage","position":null,"message":"Cannot find module '@parcel/watcher-linux-x64-glibc' from '/nix/store/rnb9xjv8b7r2ga0azbg9f9kgbms1vym2-opencode-1.0.119/lib/opencode/dist/index.js'","level":"error","specifier":"@parcel/watcher-linux-x64-glibc","importKind":"require-call","referrer":"/nix/store/rnb9xjv8b7r2ga0azbg9f9kgbms1vym2-opencode-1.0.119/lib/opencode/dist/index.js"} rejection

Hi! How can I help you today?

ERROR 2025-12-04T14:56:58 +5231ms service=state error={"name":"ResolveMessage","position":null,"message":"Cannot find module '@parcel/watcher-linux-x64-glibc' from '/nix/store/rnb9xjv8b7r2ga0azbg9f9kgbms1vym2-opencode-1.0.119/lib/opencode/dist/index.js'","level":"error","specifier":"@parcel/watcher-linux-x64-glibc","importKind":"require-call","referrer":"/nix/store/rnb9xjv8b7r2ga0azbg9f9kgbms1vym2-opencode-1.0.119/lib/opencode/dist/index.js"} key=/home/roman/Documents/server Error while disposing state:
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.60, NixOS, 26.05 (Yarara), 26.05.20251202.418468a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/xsdf4r7hl94n1a1kjj02ibs611jnmadn-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/467848
