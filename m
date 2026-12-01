From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] various: unbreak packages on darwin (1/8)
Date: Tue, 01 Dec 2026 09:54:57 +0000
Message-ID: <596021.c7307393711@nixpkgs.nixlore.dev>
In-Reply-To: <596021@nixpkgs.nixlore.dev>
References: <596021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596021#issuecomment-7307393711
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 596021 -p python3Packages.hmmlearn -p python3Packages.kestra -p python3Packages.matplotlib-venn -p python3Packages.pyhanko -p python3Packages.pypass -p python3Packages.pysmbc -p python3Packages.simpful -p python3Packages.trytond -p maigret -p zim`
Commit: [`7ca9a03181e587971358c80a1b15c3e5227eb35f`](https://github.com/NixOS/nixpkgs/commit/7ca9a03181e587971358c80a1b15c3e5227eb35f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7ca9a03181e587971358c80a1b15c3e5227eb35f..pull/596021/head))
Merge: [`ad6182510d2dfb5f548d6cb377cceacbc9f99f40`](https://github.com/NixOS/nixpkgs/commit/ad6182510d2dfb5f548d6cb377cceacbc9f99f40)

Triggered by @DaVinci42 (4347318)
Logs: https://github.com/DaVinci42/nixpkgs-review-gha/actions/runs/46617671451/attempts/1

---
### `x86_64-linux`
:white_check_mark: 10 packages built:

- python3Packages.kestra
- python3Packages.matplotlib-venn
- python3Packages.pyhanko
- python3Packages.pypass
- maigret
- python3Packages.simpful
- python3Packages.pysmbc
- zim
- python3Packages.trytond
- python3Packages.hmmlearn

---
### `aarch64-linux`
:white_check_mark: 10 packages built:

- python3Packages.kestra
- python3Packages.matplotlib-venn
- python3Packages.pyhanko
- maigret
- python3Packages.pypass
- python3Packages.simpful
- python3Packages.pysmbc
- zim
- python3Packages.trytond
- python3Packages.hmmlearn

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 5 packages failed to build:

- maigret
- python3Packages.matplotlib-venn
- python3Packages.pyhanko
- python3Packages.simpful
- zim
:white_check_mark: 5 packages built:

- python3Packages.hmmlearn
- python3Packages.kestra
- python3Packages.pypass
- python3Packages.pysmbc
- python3Packages.trytond
