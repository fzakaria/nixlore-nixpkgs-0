From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ocamlPackages.linol: fix compatibility with yojson 3.0.0
Date: Tue, 30 Jun 2026 12:36:58 +0000
Message-ID: <535238.c4843530903@nixpkgs.nixlore.dev>
In-Reply-To: <535238@nixpkgs.nixlore.dev>
References: <535238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535238#issuecomment-4843530903
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`da739d6`](https://github.com/Defelo/nixpkgs-review-gha/commit/da739d6f8aa042c58076aabe30a01639b6ded021))

Command: `nixpkgs-review pr 535238`
Commit: [`2a05bd3c8367a12d9d034c206b6dc79847f519bc`](https://github.com/NixOS/nixpkgs/commit/2a05bd3c8367a12d9d034c206b6dc79847f519bc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2a05bd3c8367a12d9d034c206b6dc79847f519bc..pull/535238/head))
Merge: [`4eb49671285a09c4217795f6838b8edec4ca3f38`](https://github.com/NixOS/nixpkgs/commit/4eb49671285a09c4217795f6838b8edec4ca3f38)

Triggered by @OlivierNicole (14031333)
Logs: https://github.com/OlivierNicole/nixpkgs-review-gha/actions/runs/28444433961/attempts/1

---
### `x86_64-linux`
:x: 2 packages failed to build:

- coqPackages.vscoq-language-server
- coqPackages.vsrocq-language-server (rocqPackages.vsrocq-language-server)
:white_check_mark: 4 packages built:

- ocamlPackages.dolmen_lsp (ocamlPackages_latest.dolmen_lsp)
- ocamlPackages.linol (ocamlPackages_latest.linol)
- ocamlPackages.linol-eio (ocamlPackages_latest.linol-eio)
- ocamlPackages.linol-lwt (ocamlPackages_latest.linol-lwt)

---
### `aarch64-linux`
:x: 2 packages failed to build:

- coqPackages.vscoq-language-server
- coqPackages.vsrocq-language-server (rocqPackages.vsrocq-language-server)
:white_check_mark: 4 packages built:

- ocamlPackages.dolmen_lsp (ocamlPackages_latest.dolmen_lsp)
- ocamlPackages.linol (ocamlPackages_latest.linol)
- ocamlPackages.linol-eio (ocamlPackages_latest.linol-eio)
- ocamlPackages.linol-lwt (ocamlPackages_latest.linol-lwt)

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 2 packages failed to build:

- coqPackages.vscoq-language-server
- coqPackages.vsrocq-language-server (rocqPackages.vsrocq-language-server)
:white_check_mark: 4 packages built:

- ocamlPackages.dolmen_lsp (ocamlPackages_latest.dolmen_lsp)
- ocamlPackages.linol (ocamlPackages_latest.linol)
- ocamlPackages.linol-eio (ocamlPackages_latest.linol-eio)
- ocamlPackages.linol-lwt (ocamlPackages_latest.linol-lwt)
