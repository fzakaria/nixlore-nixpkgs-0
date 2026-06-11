From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-26.05] libtpms: fix building with `-march=x86-64-v4`
Date: Thu, 11 Jun 2026 06:58:52 +0000
Message-ID: <530463.c4677998190@nixpkgs.nixlore.dev>
In-Reply-To: <530463@nixpkgs.nixlore.dev>
References: <530463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530463#issuecomment-4677998190
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`19a7901`](https://github.com/Defelo/nixpkgs-review-gha/commit/19a79016d8320d672b290ee46185540067f241e8))

Command: `nixpkgs-review pr 530463`
Commit: [`176cf4560ced41bc184b3ac029641548fae9fb86`](https://github.com/NixOS/nixpkgs/commit/176cf4560ced41bc184b3ac029641548fae9fb86) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/176cf4560ced41bc184b3ac029641548fae9fb86..pull/530463/head))
Merge: [`db20ac066ac88165e29b5f98bb2f75ba9001b014`](https://github.com/NixOS/nixpkgs/commit/db20ac066ac88165e29b5f98bb2f75ba9001b014)

Logs: https://github.com/n0099/nixpkgs-review-gha/actions/runs/27318799401/attempts/1

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 5 packages failed to build:

- darwin.linux-builder
- darwin.linux-builder-x86_64
- quickemu
- swtpm
- tpm2-totp

  :white_check_mark: 3 packages built:

- libtpms
- strongswanTPM
- tpm2-tss
