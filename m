From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rumdl: 0.2.16 -> 0.2.21
Date: Tue, 23 Jun 2026 16:57:48 +0000
Message-ID: <534634.r4555420804@nixpkgs.nixlore.dev>
In-Reply-To: <534634@nixpkgs.nixlore.dev>
References: <534634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534634#pullrequestreview-4555420804
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```console
> ls -la /nix/store/xai7n7s0izcbnvjzpw9ysgcnlc7qnl0p-rumdl-0.2.21/bin
total 18656
dr-xr-xr-x 2 root root     4096 Jan  1  1970 .
dr-xr-xr-x 4 root root     4096 Jan  1  1970 ..
-r-xr-xr-x 1 root root 19092744 Jan  1  1970 rumdl

> git checkout 4282c0e2838fa8c8adbbc63a379b27ad966dbdac

> /nix/store/xai7n7s0izcbnvjzpw9ysgcnlc7qnl0p-rumdl-0.2.21/bin/rumdl check | head -5
doc/hooks/nodejs-install-executables.section.md:8:1: [MD051] Link anchor '#npm-build-hook-example-snippet' does not exist in document headings
doc/hooks/nodejs-install-executables.section.md:16:30: [MD051] Link anchor '#fun-makeWrapper' does not exist in document headings
.github/PULL_REQUEST_TEMPLATE.md:9:1: [MD041] First line in file should be a level 1 heading
.github/PULL_REQUEST_TEMPLATE.md:28:81: [MD013] Line length 90 exceeds 80 characters
doc/contributing/submitting-changes.chapter.md:33:81: [MD013] Line length 142 exceeds 80 characters
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 534634`
Commit: `bc7c27399f7c1e304760ec05025c3b6d08370e5e`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rumdl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rumdl

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- rumdl

Reviewed-by: kachick <kachick@users.noreply.github.com>
