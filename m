From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tsgolint: fix version field, add updateScript, 0.10.1 -> 0.11.0
Date: Tue, 13 Jan 2026 17:08:04 +0000
Message-ID: <479740.c3745455934@nixpkgs.nixlore.dev>
In-Reply-To: <479740@nixpkgs.nixlore.dev>
References: <479740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479740#issuecomment-3745455934
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 479740`
Commit: `58008370f6072461d9620d8acbe5e5d6b9f93360`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- oxlint
- tsgolint

---

Error logs: `x86_64-linux`

tsgolint
<pre>flag provided but not defined: -version
✨ tsgolint - speedy TypeScript linter

Usage:
    tsgolint [OPTIONS]

Options:
    --tsconfig PATH   Which tsconfig to use. Defaults to tsconfig.json.
		--list-files      List matched files
    -h, --help        Show help
Did not find version 0.11.0 in the output of the command /nix/store/c4f0w7z0zlcsj664f1prz9mfqk59avaq-tsgolint-0.11.0/bin/tsgolint --help
✨ tsgolint - speedy TypeScript linter

Usage:
    tsgolint [OPTIONS]

Options:
    --tsconfig PATH   Which tsconfig to use. Defaults to tsconfig.json.
		--list-files      List matched files
    -h, --help        Show help</pre>
