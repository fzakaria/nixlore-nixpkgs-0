From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] various: unbreak packages on darwin (1/8)
Date: Tue, 01 Dec 2026 10:02:30 +0000
Message-ID: <596021.c7307579306@nixpkgs.nixlore.dev>
In-Reply-To: <596021@nixpkgs.nixlore.dev>
References: <596021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596021#issuecomment-7307579306
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`bfa707b`](https://github.com/Defelo/nixpkgs-review-gha/commit/bfa707b6886559a5de1a37f382be1963e1d22ad8))

Command: `nixpkgs-review pr 596021`
Commit: [`7ca9a03181e587971358c80a1b15c3e5227eb35f`](https://github.com/NixOS/nixpkgs/commit/7ca9a03181e587971358c80a1b15c3e5227eb35f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7ca9a03181e587971358c80a1b15c3e5227eb35f..pull/596021/head))
Merge: [`ad6182510d2dfb5f548d6cb377cceacbc9f99f40`](https://github.com/NixOS/nixpkgs/commit/ad6182510d2dfb5f548d6cb377cceacbc9f99f40)

Triggered by @iedame (60272)
Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/46620350332/attempts/1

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
:x: 17 packages failed to build:

- maigret
- pyhanko-cli
- python313Packages.fuzzytm
- python313Packages.lida
- python313Packages.matplotlib-venn
- python313Packages.pyfume
- python313Packages.pyhanko
- python313Packages.simpful
- python313Packages.xhtml2pdf
- python314Packages.fuzzytm
- python314Packages.lida
- python314Packages.matplotlib-venn
- python314Packages.pyfume
- python314Packages.pyhanko
- python314Packages.simpful
- python314Packages.xhtml2pdf
- zim
:white_check_mark: 13 packages built:

- pass-secret-service
- pypass
- python313Packages.hmmlearn
- python313Packages.kestra
- python313Packages.pypass
- python313Packages.pysmbc
- python313Packages.trytond
- python314Packages.hmmlearn
- python314Packages.kestra
- python314Packages.pypass
- python314Packages.pysmbc
- python314Packages.trytond
- trytond
