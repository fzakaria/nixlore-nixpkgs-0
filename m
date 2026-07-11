From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] pnpm: 11.9.0 -> 11.10.0
Date: Sat, 11 Jul 2026 10:07:38 +0000
Message-ID: <540684.c4944721659@nixpkgs.nixlore.dev>
In-Reply-To: <540684@nixpkgs.nixlore.dev>
References: <540684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540684#issuecomment-4944721659
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `tests.pnpm.pnpm_11_v4` failure is due to https://github.com/NixOS/nixpkgs/issues/525627, this is already a problem on 26.05 (weird that it doesn't affect actual packages but only our tests).

`nezha` is probably only flaky, built for me on the first try:

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 540684 --package nezha-theme-user --package nezha`
Commit: `ad901f6443c7d5c89cff0fdbf03f0a8cf3c516a0`

---
### `aarch64-darwin`

  :white_check_mark: 2 packages built:

- nezha
- nezha-theme-user
