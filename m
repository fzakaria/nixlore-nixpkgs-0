From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] krew: fix version display
Date: Mon, 16 Mar 2026 05:55:09 +0000
Message-ID: <500022.c4065228065@nixpkgs.nixlore.dev>
In-Reply-To: <500022@nixpkgs.nixlore.dev>
References: <500022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500022#issuecomment-4065228065
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I omitted those two points. First, replacing rev with tag is part of PR #480951.
Second, adding gitCommit does not seem to be common in nixpkgs, based on this [feedback](https://github.com/NixOS/nixpkgs/pull/430598#issuecomment-3148384631).

However, I agree with both, so I included them in the following cherry-pick commits:
- 1f6eab7f2db8583de23b1b3cb80ed00b71146c03
- c470e01622ef10290425a895269b224e7e5d04c9

After this change
```console
> nix run .#krew -- version 2>/dev/null | grep Git
GitTag            v0.5.0
GitCommit         8a4a6ff
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 500022`
Commit: `c470e01622ef10290425a895269b224e7e5d04c9`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- krew

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- krew

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- krew

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- krew
