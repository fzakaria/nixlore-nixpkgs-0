From: "coyotoid" <coyotoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: zed-editor
Date: Sun, 11 Jan 2026 13:51:59 +0000
Message-ID: <479036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479036
X-GitHub-Login: coyotoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

Run `nix-shell -p zed-editor`.

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
...skipping...
   Compiling streaming_diff v0.1.0 (/build/source/crates/streaming_diff)
   Compiling fraction v0.15.3
   Compiling async-dispatcher v0.1.2
   Compiling dashmap v5.5.3
   Compiling json_dotpath v1.1.0
   Compiling email_address v0.2.9
   Compiling asynchronous-codec v0.7.0
   Compiling errno v0.2.8
   Compiling bytecount v0.6.9
   Compiling num-cmp v0.1.0
   Compiling cached_proc_macro_types v0.1.1
   Compiling dotenvy v0.15.7
   Compiling cli v0.1.0 (/build/source/crates/cli)
   Compiling web-time v1.1.0
   Compiling cached v0.56.0
   Compiling dap_adapters v0.1.0 (/build/source/crates/dap_adapters)
   Compiling jsonschema v0.37.4
   Compiling exec v0.3.1
   Compiling zeromq v0.5.0-pre
   Compiling agent v0.1.0 (/build/source/crates/agent)
   Compiling crashes v0.1.0 (/build/source/crates/crashes)
   Compiling cargo_toml v0.21.0
   Compiling languages v0.1.0 (/build/source/crates/languages)
   Compiling edit_prediction v0.1.0 (/build/source/crates/edit_prediction)

thread 'main' (14796) panicked at cargo-auditable/src/rustc_wrapper.rs:109:39:
called `Option::unwrap()` on a `None` value
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
error: could not compile `project` (lib)
```

### Additional context

This is an error different to the Hydra error for this package on stable, which fails at running tests: https://hydra.nixos.org/build/318771422

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 25.11 (Xantusia), 25.11.3695.d03088749a11`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/kx2w0vzs6y6dj78azs329l372944f4vx-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/479036
