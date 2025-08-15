From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] zipline: 4.2.1 -> 4.2.3, prune node_modules
Date: Fri, 15 Aug 2025 11:16:10 +0000
Message-ID: <433960.c3191281112@nixpkgs.nixlore.dev>
In-Reply-To: <433960@nixpkgs.nixlore.dev>
References: <433960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433960#issuecomment-3191281112
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 433960 -a zipline.tests`
Commit: [`5e0dafbe09bc1e635b797bd8400a162555cf6b03`](https://github.com/NixOS/nixpkgs/commit/5e0dafbe09bc1e635b797bd8400a162555cf6b03) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5e0dafbe09bc1e635b797bd8400a162555cf6b03..pull/433960/head))
Merge: [`930bb82edbb652560e84632e31a512b7551cb323`](https://github.com/NixOS/nixpkgs/commit/930bb82edbb652560e84632e31a512b7551cb323)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16988600504

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 2 packages built:

- zipline
- zipline.tests.zipline

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- zipline

  :grey_question: 1 package not supported by the current system:

- zipline.tests.zipline
