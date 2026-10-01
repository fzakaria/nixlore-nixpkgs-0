From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: clickhouse
Date: Thu, 01 Oct 2026 22:03:34 +0000
Message-ID: <569202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569202
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

try building clickhouse on unstable (specifically a commit after 2026-09-29)

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/347312812

### Relevant log output

```console
>>> referenced by stripped.o:(.text._RNvXs9_NtNtNtNtCscZ24NcmX4WE_12aho_corasick6packed5teddy7builder6x86_64INtB5_8SlimAVX2Kj4_ENtNtCs6Xa2QwhY5JM_4core3fmt5Debug3fmtBd_+0x2c) in archive rust/workspace/lib_ch_rust_prql.a

ld.lld: error: undefined symbol: 
>>> referenced by stripped.o:(.text._RNvXs_NtNtNtNtCscZ24NcmX4WE_12aho_corasick6packed5teddy7builder6x86_64INtB4_9SlimSSSE3Kj2_ENtNtCs6Xa2QwhY5JM_4core3fmt5Debug3fmtBc_+0xf) in archive rust/workspace/lib_ch_rust_prql.a

ld.lld: error: undefined symbol: 
>>> referenced by stripped.o:(.text._RNvXsf_NtNtNtNtCscZ24NcmX4WE_12aho_corasick6packed5teddy7builder6x86_64INtB5_8SlimAVX2Kj3_ENtB7_9SearcherT4find+0x3ad) in archive rust/workspace/lib_ch_rust_prql.a
>>> referenced by stripped.o:(.text._RNvXsf_NtNtNtNtCscZ24NcmX4WE_12aho_corasick6packed5teddy7builder6x86_64INtB5_8SlimAVX2Kj3_ENtB7_9SearcherT4find+0x53d) in archive rust/workspace/lib_ch_rust_prql.a
>>> referenced by stripped.o:(.text._RNvXsf_NtNtNtNtCscZ24NcmX4WE_12aho_corasick6packed5teddy7builder6x86_64INtB5_8SlimAVX2Kj3_ENtB7_9SearcherT4find+0x79c) in archive rust/workspace/lib_ch_rust_prql.a
>>> referenced 9 more times

ld.lld: error: undefined symbol: 
>>> referenced by stripped.o:(.text._RNvXsj_NtNtNtNtCscZ24NcmX4WE_12aho_corasick6packed5teddy7builder6x86_64INtB5_7FatAVX2Kj1_ENtNtCs6Xa2QwhY5JM_4core3fmt5Debug3fmtBd_+0x1a) in archive rust/workspace/lib_ch_rust_prql.a
>>> referenced by stripped.o:(.text._RNvXsj_NtNtNtNtCscZ24NcmX4WE_12aho_corasick6packed5teddy7builder6x86_64INtB5_7FatAVX2Kj2_ENtNtCs6Xa2QwhY5JM_4core3fmt5Debug3fmtBd_+0x1a) in archive rust/workspace/lib_ch_rust_prql.a
>>> referenced by stripped.o:(.text._RNvXsj_NtNtNtNtCscZ24NcmX4WE_12aho_corasick6packed5teddy7builder6x86_64INtB5_7FatAVX2Kj3_ENtNtCs6Xa2QwhY5JM_4core3fmt5Debug3fmtBd_+0x1a) in archive rust/workspace/lib_ch_rust_prql.a

ld.lld: error: undefined symbol: 
>>> referenced by stripped.o:(.text._RNvXsq_NtNtNtCscZ24NcmX4WE_12aho_corasick6packed5teddy7genericINtB5_5TeddyKj8_ENtNtCs6Xa2QwhY5JM_4core3fmt5Debug3fmtBb_+0x25) in archive rust/workspace/lib_ch_rust_prql.a

ld.lld: error: undefined symbol: 
>>> referenced by stripped.o:(.text._RNvXsq_NtNtNtCscZ24NcmX4WE_12aho_corasick6packed5teddy7genericINtB5_5TeddyKj8_ENtNtCs6Xa2QwhY5JM_4core3fmt5Debug3fmtBb_+0x33) in archive rust/workspace/lib_ch_rust_prql.a

ld.lld: error: undefined symbol: 
>>> referenced by stripped.o:(.text._RNvXsq_NtNtNtCscZ24NcmX4WE_12aho_corasick6packed5teddy7genericINtB5_5TeddyKj8_ENtNtCs6Xa2QwhY5JM_4core3fmt5Debug3fmtBb_+0x89) in archive rust/workspace/lib_ch_rust_prql.a

ld.lld: error: undefined symbol: 
>>> referenced by stripped.o:(.text._RNvXsq_NtNtNtCscZ24NcmX4WE_12aho_corasick6packed5teddy7genericINtB5_5TeddyKj8_ENtNtCs6Xa2QwhY5JM_4core3fmt5Debug3fmtBb_+0x9c) in archive rust/workspace/lib_ch_rust_prql.a

ld.lld: error: undefined symbol: 
>>> referenced by stripped.o:(.text._RNvXsq_NtNtNtCscZ24NcmX4WE_12aho_corasick6packed5teddy7genericINtB5_5TeddyKj8_ENtNtCs6Xa2QwhY5JM_4core3fmt5Debug3fmtBb_+0xa3) in archive rust/workspace/lib_ch_rust_prql.a

ld.lld: error: undefined symbol: 
>>> referenced by stripped.o:(.data.rel.ro..Lanon.c96442589f03a41a3153e73d06f176bc.10+0x0) in archive rust/workspace/lib_ch_rust_prql.a

ld.lld: error: undefined symbol: 
>>> referenced by stripped.o:(.data.rel.ro..Lanon.c96442589f03a41a3153e73d06f176bc.10+0x18) in archive rust/workspace/lib_ch_rust_prql.a

ld.lld: error: undefined symbol: 
>>> referenced by stripped.o:(.data.rel.ro..Lanon.c96442589f03a41a3153e73d06f176bc.11+0x20) in archive rust/workspace/lib_ch_rust_prql.a

ld.lld: error: undefined symbol: 
>>> referenced by stripped.o:(.data.rel.ro..Lanon.c96442589f03a41a3153e73d06f176bc.15+0x18) in archive rust/workspace/lib_ch_rust_prql.a

ld.lld: error: undefined symbol: 
>>> referenced by stripped.o:(.data.rel.ro..Lanon.c96442589f03a41a3153e73d06f176bc.16+0x18) in archive rust/workspace/lib_ch_rust_prql.a

ld.lld: error: too many errors emitted, stopping now (use --error-limit=0 to see all errors)
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
ninja: build stopped: subcommand failed.
```

### Additional context

takes too long to build so didn't verify on my machine, but it did start building

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.8-xanmod1, NixOS, 26.11 (Zokor), 26.11.20260929.b4fd65b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.3
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/jacek/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/jacek/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/jacek/.nix-profile/etc/xdg/nix/nix.conf:/home/jacek/.local/state/nix/profile/etc/xdg/nix/nix.conf:/home/jacek/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/jacek/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/266a47qinw628xmr6309i5b8923mz8xz-lix-2.95.3/share`
 - nixpkgs: `/nix/store/8gyxphaiinb52332399jqxg7s56kb3pj-source`

### Notify maintainers

@thevar1able 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/569202
