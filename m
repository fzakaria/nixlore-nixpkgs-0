From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] isabelle: fixup and make vscode work
Date: Mon, 19 Jan 2026 16:36:28 +0000
Message-ID: <481670.c3769259318@nixpkgs.nixlore.dev>
In-Reply-To: <481670@nixpkgs.nixlore.dev>
References: <481670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481670#issuecomment-3769259318
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the stdenv and copy changes should be in their own commits

Done, sorry about the noise, was having some git problems. I have tested the vscode integration by opening it up in an isabelle theory and exploring a bit, and the lsp seems to work as expected. Also:

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 481670`
Commit: `f12d912eec0102f2ec0c6b2c0309268c0eb1372d`

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- isabelle
- isabelle-components.isabelle-linter
- nixpkgs-manual
- tlaps
