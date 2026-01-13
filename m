From: "teatwig" <teatwig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/regreet: Disable client side decorations by default
Date: Tue, 13 Jan 2026 16:33:11 +0000
Message-ID: <478883.c3745288434@nixpkgs.nixlore.dev>
In-Reply-To: <478883@nixpkgs.nixlore.dev>
References: <478883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478883#issuecomment-3745288434
X-GitHub-Login: teatwig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm that this fixes the issue for me too :+1:

(kinda useless nixpkgs-review since we don't have any tests for the module, but here it is anyway)

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 478883`
Commit: `c1c9d2c0c957a9421eb76b10cdbaf822064d0946`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- nixpkgs-manual
