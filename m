From: "VTimofeenko" <VTimofeenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snowflake-cli: 3.11.0 -> 3.13.1
Date: Mon, 03 Nov 2025 01:17:45 +0000
Message-ID: <445841.c3478633106@nixpkgs.nixlore.dev>
In-Reply-To: <445841@nixpkgs.nixlore.dev>
References: <445841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445841#issuecomment-3478633106
X-GitHub-Login: VTimofeenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Odd, review did pass originally. `x86-64-linux` passes now after some tests were removed. I can test `aarch64-darwin` and `-linux` tomorrow.

New results:

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `1e253878517a9aae6cf3ea262842fdc90800876c`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- snowflake-cli
- snowflake-cli.dist
