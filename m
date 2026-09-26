From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_23.lldb: fix build on darwin
Date: Sat, 26 Sep 2026 05:46:12 +0000
Message-ID: <567008.c5843630741@nixpkgs.nixlore.dev>
In-Reply-To: <567008@nixpkgs.nixlore.dev>
References: <567008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567008#issuecomment-5843630741
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d5406bd`](https://github.com/Defelo/nixpkgs-review-gha/commit/d5406bd898086f9664e811afd875cd573ad6f860))

Command: `nixpkgs-review pr 567008`
Commit: [`9fd9652966c579a890e14f850ef9d77933204fba`](https://github.com/NixOS/nixpkgs/commit/9fd9652966c579a890e14f850ef9d77933204fba) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9fd9652966c579a890e14f850ef9d77933204fba..pull/567008/head))
Merge: [`1658abecf6c6eb1744ce60bbfcd48334787c33df`](https://github.com/NixOS/nixpkgs/commit/1658abecf6c6eb1744ce60bbfcd48334787c33df)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/36220821487/attempts/1

---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- llvmPackages_23.lldb-manpages

  :white_check_mark: 2 packages built:

- llvmPackages_23.lldb
- llvmPackages_23.lldbPlugins.llef
