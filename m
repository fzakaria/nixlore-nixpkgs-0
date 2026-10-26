From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsonschema-cli: 0.58.6 -> 0.60.1
Date: Mon, 26 Oct 2026 17:38:34 +0000
Message-ID: <579305.r5656400658@nixpkgs.nixlore.dev>
In-Reply-To: <579305@nixpkgs.nixlore.dev>
References: <579305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579305#pullrequestreview-5656400658
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```console
> patchelf --print-needed /nix/store/b820aczfc1m42h01a4a9dp3a3a0ql3jf-jsonschema-cli-0.60.1/bin/jsonschema-cli
libcrypto.so
libgcc_s.so.1
libm.so.6
libc.so.6
ld-linux-x86-64.so.2

> tree /nix/store/b820aczfc1m42h01a4a9dp3a3a0ql3jf-jsonschema-cli-0.60.1
/nix/store/b820aczfc1m42h01a4a9dp3a3a0ql3jf-jsonschema-cli-0.60.1
└── bin
    └── jsonschema-cli

2 directories, 1 file
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 579305`
Commit: `563ebf273331ebdeff326fb8eec0ad23bde33a07`

---
### `x86_64-linux`

  ✅ 1 package built:

- jsonschema-cli

---
### `aarch64-linux`

  ✅ 1 package built:

- jsonschema-cli

---
### `aarch64-darwin` (sandbox=true)

  ✅ 1 package built:

- jsonschema-cli

---
### `aarch64-darwin` (sandbox=false)

  ✅ 1 package built:

- jsonschema-cli

---

[Built in this run](https://github.com/kachick/nixpkgs-reviewing-workspace/actions/runs/40368083699) (nixpkgs-review 4.0.0)

Reviewed-by: kachick <kachick@users.noreply.github.com>
