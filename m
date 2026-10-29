From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rumdl: 0.2.79 -> 0.3.2
Date: Thu, 29 Oct 2026 15:11:48 +0000
Message-ID: <580437.r5700104660@nixpkgs.nixlore.dev>
In-Reply-To: <580437@nixpkgs.nixlore.dev>
References: <580437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580437#pullrequestreview-5700104660
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```console
> tree
.
├── bin
│   └── rumdl
└── share
    ├── bash-completion
    │   └── completions
    │       └── rumdl.bash
    ├── fish
    │   └── vendor_completions.d
    │       └── rumdl.fish
    └── zsh
        └── site-functions
            └── _rumdl

9 directories, 4 files

> patchelf --print-needed /nix/store/qgijbcm8lws5p303d664nr9iab7j9dzh-rumdl-0.3.2/bin/rumdl
libgcc_s.so.1
libm.so.6
libc.so.6
```
`rumdl check` works for some files.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 580437`
Commit: `3f01a8586a012365a080cdf677b3ecba42fd590b`

---
### `x86_64-linux`

  ✅ 1 package built:

- rumdl

---
### `aarch64-linux`

  ✅ 1 package built:

- rumdl

---
### `aarch64-darwin` (sandbox=true)

  ✅ 1 package built:

- rumdl

---
### `aarch64-darwin` (sandbox=false)

  ✅ 1 package built:

- rumdl

---

[Built in this run](https://github.com/kachick/nixpkgs-reviewing-workspace/actions/runs/40851983234) (nixpkgs-review 4.0.0)

Reviewed-by: kachick <kachick@users.noreply.github.com>
