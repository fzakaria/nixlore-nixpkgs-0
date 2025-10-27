From: "rowanG077" <rowanG077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: solvespace: frequent crashes
Date: Mon, 27 Oct 2025 22:53:41 +0000
Message-ID: <456311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456311
X-GitHub-Login: rowanG077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

After https://github.com/NixOS/nixpkgs/pull/450858/files has been merged solvespace has been very frequently crashing. Upstream has indicated it is probably due to bugs in the mimalloc version packaged by nixos. See https://github.com/solvespace/solvespace/issues/1632

### Steps to reproduce

Just run it, draw for a few minutes and it will crash.

### Expected behaviour

No crash

### Screenshots

_No response_

### Relevant log output

```console
Vector::WithMagnitude(-11) of zero vector!
Vector::WithMagnitude(-11) of zero vector!
Vector::WithMagnitude(-11) of zero vector!
Vector::WithMagnitude(-11) of zero vector!
**
GLib-GObject:ERROR:../gobject/gtype.c:2041:type_iface_vtable_base_init_Wm: assertion failed: (iface->data && entry && entry->vtable == NULL && iholder && iholder->info)
Bail out! GLib-GObject:ERROR:../gobject/gtype.c:2041:type_iface_vtable_base_init_Wm: assertion failed: (iface->data && entry && entry->vtable == NULL && iholder && iholder->info)

Thread 1 ".solvespace-wra" received signal SIGABRT, Aborted.
0x0000fffff62a2134 in __pthread_kill_implementation () from /nix/store/cnw00vg7w28qsn4jc6vxbwlignc35w4n-glibc-2.40-66/lib/libc.so.6
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.15.10-asahi, NixOS, 25.11 (Xantusia), 25.11pre880095.5e2a59a5b1a8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/9f5dwv7fmimdas0by3iw40pxnnrx9avf-nixos/nixos`

### Notify maintainers

@fpletz @edef 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/456311
