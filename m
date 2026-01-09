From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netgen-vlsi: init at 1.5.314
Date: Fri, 09 Jan 2026 15:14:18 +0000
Message-ID: <477797.r3644361112@nixpkgs.nixlore.dev>
In-Reply-To: <477797@nixpkgs.nixlore.dev>
References: <477797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477797#pullrequestreview-3644361112
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> Any reason why aarch64-darwin and x86_64-darwin aren't in supported platforms?
>
> EDIT: Builds fine on aarch64-darwin incidentally: `NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 nix-build -A netgen-vlsi`

Thanks, nice catch!

## `nixpkgs-review` result for [#477797](https://github.com/NixOS/nixpkgs/pull/477797)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 477797`
Commit: [`c371f7c8f609b18689e1ff0519b0de60e572a352`](https://github.com/NixOS/nixpkgs/commit/c371f7c8f609b18689e1ff0519b0de60e572a352) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c371f7c8f609b18689e1ff0519b0de60e572a352..pull/477797/head))
Merge: [`bf0fb91b30e844f94c5516e17b76e55881f86151`](https://github.com/NixOS/nixpkgs/commit/bf0fb91b30e844f94c5516e17b76e55881f86151)

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/20855705110

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- netgen-vlsi

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- netgen-vlsi

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- netgen-vlsi

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- netgen-vlsi

Reviewed-by: eljamm <eljamm@users.noreply.github.com>
