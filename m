From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] python3Packages.protobuf5: 5.29.4 -> 5.29.5
Date: Sat, 30 Aug 2025 06:15:54 +0000
Message-ID: <438490.c3238991155@nixpkgs.nixlore.dev>
In-Reply-To: <438490@nixpkgs.nixlore.dev>
References: <438490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438490#issuecomment-3238991155
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(skipped `openroad` on `aarch64-linux` since it failed to build in a reasonable time frame, even before this PR)

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 438490 --checkout commit --skip-package openroad`
Commit: `d866cfcbd779a91bfcea62a1703cf38fb3b9ccb0`

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- or-tools
- or-tools.python (python312Packages.ortools, python312Packages.ortools.python)
- python312Packages.protobuf5
- python312Packages.protobuf5.dist
- python313Packages.ortools (python313Packages.ortools.python)
- python313Packages.protobuf5
- python313Packages.protobuf5.dist
