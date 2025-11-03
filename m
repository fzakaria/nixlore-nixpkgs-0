From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cmake: setup-hooks: take structural `cmakeEntries`
Date: Mon, 03 Nov 2025 17:05:15 +0000
Message-ID: <442017.c3481590732@nixpkgs.nixlore.dev>
In-Reply-To: <442017@nixpkgs.nixlore.dev>
References: <442017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442017#issuecomment-3481590732
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 442017 -p cmakeMinimal -p cmake -p bcc`
Commit: [`182e3ab18e0da37cd575c8dd823a8dc968b8128d`](https://github.com/NixOS/nixpkgs/commit/182e3ab18e0da37cd575c8dd823a8dc968b8128d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/182e3ab18e0da37cd575c8dd823a8dc968b8128d..pull/442017/head))
Merge: [`5ccef07aff19527b94145ca080d073effd244e03`](https://github.com/NixOS/nixpkgs/commit/5ccef07aff19527b94145ca080d073effd244e03)

Logs: https://github.com/ShamrockLee/nixpkgs-review-gha/actions/runs/19035963338

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- bcc
- bcc.man (bcc.man.man)

  :white_check_mark: 4 packages built:

- cmake
- cmake.debug (cmake.debug.debug)
- cmakeMinimal
- cmakeMinimal.debug (cmakeMinimal.debug.debug)

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- bcc
- bcc.man (bcc.man.man)

  :white_check_mark: 4 packages built:

- cmake
- cmake.debug (cmake.debug.debug)
- cmakeMinimal
- cmakeMinimal.debug (cmakeMinimal.debug.debug)

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- cmake
- cmakeMinimal

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- cmake
- cmakeMinimal
