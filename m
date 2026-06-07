From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asccli: 1.5.4 -> 2.5.0
Date: Sun, 07 Jun 2026 07:24:20 +0000
Message-ID: <528672.c4641778518@nixpkgs.nixlore.dev>
In-Reply-To: <528672@nixpkgs.nixlore.dev>
References: <528672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528672#issuecomment-4641778518
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 528672`
Commit: [`546078143701ca98fbc8ffd4fe6728f3f97d90eb`](https://github.com/NixOS/nixpkgs/commit/546078143701ca98fbc8ffd4fe6728f3f97d90eb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/546078143701ca98fbc8ffd4fe6728f3f97d90eb..pull/528672/head))
Merge: [`2e206e452fd2864718dbb32596f20822faeeb9bc`](https://github.com/NixOS/nixpkgs/commit/2e206e452fd2864718dbb32596f20822faeeb9bc)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/27085548595

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-528672-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/7lchs298jnl7rvlc8iylyp4ahbfv0g60-asccli-1.9.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-528672-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/0v8l3fc29fmw0b9aha8c98m1p0ch7zis-asccli-1.9.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- asccli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- asccli

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- asccli

---

asccli
<pre>

DESCRIPTION
  View an SCM pull request by ID.

USAGE
  asc xcode-cloud scm pull-requests view --id &quot;PR_ID&quot;

Examples:
  asc xcode-cloud scm pull-requests view --id &quot;PR_ID&quot;

FLAGS
  --id           SCM pull request ID
  --output       Output format: json, table, markdown (default: json)
  --pretty       Pretty-print JSON output (default: false)

FAIL
FAIL	github.com/rudrankriyam/App-Store-Connect-CLI/internal/cli/cmdtest	382.985s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- asccli

---

asccli
<pre>

DESCRIPTION
  View an SCM pull request by ID.

USAGE
  asc xcode-cloud scm pull-requests view --id &quot;PR_ID&quot;

Examples:
  asc xcode-cloud scm pull-requests view --id &quot;PR_ID&quot;

FLAGS
  --id           SCM pull request ID
  --output       Output format: json, table, markdown (default: json)
  --pretty       Pretty-print JSON output (default: false)

FAIL
FAIL	github.com/rudrankriyam/App-Store-Connect-CLI/internal/cli/cmdtest	187.535s
FAIL</pre>
