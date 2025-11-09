From: "MrSom3body" <MrSom3body@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: modrinth-app
Date: Sun, 09 Nov 2025 20:14:00 +0000
Message-ID: <460140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460140
X-GitHub-Login: MrSom3body
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

1. Build `modrinth-app`

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
Compiling gdk v0.18.2
Compiling gdkx11 v0.18.2
Compiling sqlx v0.8.6
Compiling webkit2gtk v2.0.1
Compiling tao v0.34.0
Compiling muda v0.17.0
Compiling tauri-plugin-single-instance v2.3.0
error: struct `OfflinePayload` is never constructed
--> packages/app-lib/src/event/mod.rs:195:12
|
195 | pub struct OfflinePayload {
|            ^^^^^^^^^^^^^^
|
= note: `-D dead-code` implied by `-D warnings`
= help: to override `-D warnings` add `#[allow(dead_code)]`

error: could not compile `theseus` (lib) due to 1 previous error
Error failed to build app: failed to build app
```

### Additional context

The build failure didn't happen in the PR in which modrinth got updated, but started happening afterwards

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.17.7, NixOS, 25.11 (Xantusia), 25.11.20251105.ae814fd`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.31.2`
- nixpkgs: `/nix/store/mdf5s0a86b7lnh38b71mkgzz5ca9f8gm-source`

### Notify maintainers

@getchoo 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/460140
