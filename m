From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-airflow: 3.3.0 -> 3.3.1
Date: Tue, 18 Aug 2026 11:11:40 +0000
Message-ID: <545537.c5327343980@nixpkgs.nixlore.dev>
In-Reply-To: <545537@nixpkgs.nixlore.dev>
References: <545537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545537#issuecomment-5327343980
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest push just dropped overriden smmap, which seems to fix the httpx2 on darwin

## :white_check_mark: `nixpkgs-review` result for [#545537](https://github.com/NixOS/nixpkgs/pull/545537)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0ab82d`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0ab82d778a1d560a28162740e63d23dad3e546c))

Command: `nixpkgs-review pr 545537`
Commit: [`bcdfa8feb2a658b4b24af0e03cc73223e51a0642`](https://github.com/NixOS/nixpkgs/commit/bcdfa8feb2a658b4b24af0e03cc73223e51a0642) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bcdfa8feb2a658b4b24af0e03cc73223e51a0642..pull/545537/head))
Merge: [`ac434c94fdcb65ccfa4d6e1f3d047e93c6f270aa`](https://github.com/NixOS/nixpkgs/commit/ac434c94fdcb65ccfa4d6e1f3d047e93c6f270aa)

Logs: https://github.com/taranarmo/nixpkgs-review-gha/actions/runs/32125896842/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- apache-airflow

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- apache-airflow

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- apache-airflow
