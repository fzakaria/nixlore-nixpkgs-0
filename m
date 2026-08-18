From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: prs: 0.5.7 broken on darwin only
Date: Tue, 18 Aug 2026 23:18:50 +0000
Message-ID: <554107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554107
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

```
       >    Compiling ansi-escapes v0.2.0
       > warning: unused import: `copypasta_ext::display::DisplayServer`
       >  --> cli/src/util/clipboard.rs:8:5
       >   |
       > 8 | use copypasta_ext::display::DisplayServer;
       >   |     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   |
       >   = note: `#[warn(unused_imports)]` (part of `#[warn(unused)]`) on by default
       >
       > error[E0599]: no method named `close` found for struct `NotificationHandle` in the current scope
       >    --> cli/src/util/clipboard.rs:666:16
       >     |
       > 666 |         self.0.close();
       >     |                ^^^^^
       >     |
       > help: there is a method `clone` with a similar name
       >     |
       > 666 -         self.0.close();
       > 666 +         self.0.clone();
       >     |
       >
       > For more information about this error, try `rustc --explain E0599`.
       > warning: `prs-cli` (bin "prs") generated 1 warning
       > error: could not compile `prs-cli` (bin "prs") due to 1 previous error; 1 warning emitted
       > warning: build failed, waiting for other jobs to finish...
       For full logs, run:
         nix log /nix/store/hdlcpcq15j97sjsm3v8c7paaqhq8xla0-prs-0.5.7.drv
```

### Steps to reproduce

try to build prs on unstable for aarch64-darwin.

### Expected behaviour

it works

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.6.0, macOS 26.6.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.21.9) 2.34.8`
 - nixpkgs: `/nix/store/xk2kl6xaj4dp0rdnk6p32nrwhkxmi7vp-source`
```

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/554107
