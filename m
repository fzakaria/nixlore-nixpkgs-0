From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.meta.pyrefly: init at 0.36.2
Date: Fri, 10 Oct 2025 15:38:05 +0000
Message-ID: <450445.c3390821003@nixpkgs.nixlore.dev>
In-Reply-To: <450445@nixpkgs.nixlore.dev>
References: <450445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450445#issuecomment-3390821003
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#450445](https://github.com/NixOS/nixpkgs/pull/450445)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 450445`
Commit: [`ba9962fbced12c3b020a84e1a84207ce12cb3da2`](https://github.com/NixOS/nixpkgs/commit/ba9962fbced12c3b020a84e1a84207ce12cb3da2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ba9962fbced12c3b020a84e1a84207ce12cb3da2..pull/450445/head))
Merge: [`a0d05979123c814f5a326fd644f38f37c5693eac`](https://github.com/NixOS/nixpkgs/commit/a0d05979123c814f5a326fd644f38f37c5693eac)

Logs: https://github.com/FKouhai/nixpkgs-review-gha/actions/runs/18411068737

---
### `x86_64-linux`

  :x: 1 package failed to build:

- vscode-extensions.meta.pyrefly

---
### `aarch64-linux`

  :x: 1 package failed to build:

- vscode-extensions.meta.pyrefly

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.meta.pyrefly

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- vscode-extensions.meta.pyrefly

I feel like im getting trolled by this, I've checked the logs on the runner and now thats what I see
```
error: hash mismatch in fixed-output derivation '/nix/store/z6xa0rskyc6wnpj0cz6i8iwgnxidxnkz-meta-pyrefly.zip.drv':
         specified: sha256-w8D86OrPmxFA4dhShvaFpIbjE49TGoEOSHancwfEklI=
            got:    sha256-UWOUB/Lz0F/pq/Eo9+r3mnrYzhKkiCSujj9Tm1EYhcU=
```
