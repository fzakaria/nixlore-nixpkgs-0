From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [staging-next] Build failure: protobufc
Date: Sat, 07 Mar 2026 13:22:03 +0000
Message-ID: <497555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497555
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

nix build nixpkgs/staging-next#protobufc

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/323470712

### Relevant log output

```console
Running phase: buildPhase
build flags: SHELL=/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash
  GEN      protobuf-c/protobuf-c.pb.cc
  CXX      protoc-gen-c/protoc_gen_c-c_bytes_field.o
protoc-gen-c/c_bytes_field.cc: In member function 'virtual void protobuf_c::BytesFieldGenerator::GenerateStructMembers(google::protobuf::io::Printer*) const':
protoc-gen-c/c_bytes_field.cc:97:24: error: 'const class google::protobuf::FieldDescriptor' has no member named 'label'; did you mean 'Label'?
   97 |   switch (descriptor_->label()) {
      |                        ^~~~~
      |                        Label
protoc-gen-c/c_bytes_field.cc: In member function 'virtual void protobuf_c::BytesFieldGenerator::GenerateStaticInit(google::protobuf::io::Printer*) const':
protoc-gen-c/c_bytes_field.cc:138:24: error: 'const class google::protobuf::FieldDescriptor' has no member named 'label'; did you mean 'Label'?
  138 |   switch (descriptor_->label()) {
      |                        ^~~~~
      |                        Label
make: *** [Makefile:1626: protoc-gen-c/protoc_gen_c-c_bytes_field.o] Error 1
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.19.5, NixOS, 26.05 (Yarara), 26.05.20260302.fef4edd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.0-pre20260302-dev_092064d
System type: aarch64-linux
Additional system types: 
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/yuka/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/yuka/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/yuka/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/yuka/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/619j9x09m202z4xjl10hl909b09kynra-lix-2.95.0-pre20260302-dev_092064d/share`
 - nixpkgs: `/nix/store/nhc6ka5fmzp4mys8bp249hndwf53bvi5-source`


### Notify maintainers

@NickCao 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/497555
