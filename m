From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] reaction: 2.2.1 -> 2.3.0; reaction-plugins: init
Date: Tue, 17 Feb 2026 15:19:06 +0000
Message-ID: <490062.c3915328527@nixpkgs.nixlore.dev>
In-Reply-To: <490062@nixpkgs.nixlore.dev>
References: <490062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490062#issuecomment-3915328527
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#490062](https://github.com/NixOS/nixpkgs/pull/490062)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 490062`
Commit: [`027a2e05df670ca132f9914fe5f3d75052c44c95`](https://github.com/NixOS/nixpkgs/commit/027a2e05df670ca132f9914fe5f3d75052c44c95) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/027a2e05df670ca132f9914fe5f3d75052c44c95..pull/490062/head))
Merge: [`f1fa2388e7aa59c7b867022a54e29164592ec0f7`](https://github.com/NixOS/nixpkgs/commit/f1fa2388e7aa59c7b867022a54e29164592ec0f7)

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/22103456914

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 3 packages built:

- reaction
- reaction-plugins.reaction-plugin-ipset
- reaction-plugins.reaction-plugin-virtual

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 3 packages built:

- reaction
- reaction-plugins.reaction-plugin-ipset
- reaction-plugins.reaction-plugin-virtual

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- reaction

  :white_check_mark: 1 package built:

- reaction-plugins.reaction-plugin-virtual

---

Error logs: `x86_64-darwin`

reaction
<pre>    |                     ^^^^^^
    |
   --&gt; /nix/var/nix/builds/nix-55918-16770572/rustc-1.92.0-src/library/std/src/os/darwin/fs.rs:43:8
    |
    = note: the method is available for `std::fs::Metadata` here
    |
    = help: items from traits can only be used if the trait is in scope
help: trait `MetadataExt` which provides `st_uid` is implemented but not in scope; perhaps you want to import it
    |
  1 + use std::os::darwin::fs::MetadataExt;
    |
help: there is a method `st_gid` with a similar name
    |
148 -             if stat.st_uid() != 0 {
148 +             if stat.st_gid() != 0 {
    |

For more information about this error, try `rustc --explain E0599`.
error: could not compile `reaction` (lib) due to 1 previous error
warning: build failed, waiting for other jobs to finish...</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- reaction

  :white_check_mark: 1 package built:

- reaction-plugins.reaction-plugin-virtual

---

Error logs: `aarch64-darwin`

reaction
<pre>    |                     ^^^^^^
    |
   --&gt; /nix/var/nix/builds/nix-66980-3492857038/rustc-1.92.0-src/library/std/src/os/darwin/fs.rs:43:8
    |
    = note: the method is available for `std::fs::Metadata` here
    |
    = help: items from traits can only be used if the trait is in scope
help: trait `MetadataExt` which provides `st_uid` is implemented but not in scope; perhaps you want to import it
    |
  1 + use std::os::darwin::fs::MetadataExt;
    |
help: there is a method `st_gid` with a similar name
    |
148 -             if stat.st_uid() != 0 {
148 +             if stat.st_gid() != 0 {
    |

For more information about this error, try `rustc --explain E0599`.
error: could not compile `reaction` (lib) due to 1 previous error
warning: build failed, waiting for other jobs to finish...</pre>
