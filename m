From: "wrmilling" <wrmilling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] k3s: update all packages
Date: Wed, 03 Sep 2025 14:42:16 +0000
Message-ID: <439288.r3181021218@nixpkgs.nixlore.dev>
In-Reply-To: <439288@nixpkgs.nixlore.dev>
References: <439288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439288#pullrequestreview-3181021218
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, `nix-build -A k3s.tests`, `nix-build -A k3s_1_32.tests`, and `nix-build -A k3s_1_31.tests` appeared to complete successfully.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 439288`
Commit: `bf96d584ce42086f702b719e2ab785a1171c88fb`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- k3s
- k3s_1_31
- k3s_1_32

Reviewed-by: wrmilling <wrmilling@users.noreply.github.com>
