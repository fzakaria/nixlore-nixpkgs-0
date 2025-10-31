From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] commit-lsp: init at 0.2.1
Date: Fri, 31 Oct 2025 05:31:57 +0000
Message-ID: <457061.r3402622914@nixpkgs.nixlore.dev>
In-Reply-To: <457061@nixpkgs.nixlore.dev>
References: <457061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457061#pullrequestreview-3402622914
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
./result/bin/commit-lsp lint README.md
[2:1] The second line should be empty!
```
I don't think this package needs `gitMinimal` as a dependency.
Could you update `meta.changelog`? Otherwise, LGTM 👍

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 457061`
Commit: `b3db42aa6dabdc776b584f4ac8dd9cf6f213bc0e`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- commit-lsp

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- commit-lsp

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- commit-lsp

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- commit-lsp
