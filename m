From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [release-26.05] lemmy-server: 0.19.19 -> 0.19.21
Date: Mon, 02 Nov 2026 17:50:42 +0000
Message-ID: <582284.c6584215709@nixpkgs.nixlore.dev>
In-Reply-To: <582284@nixpkgs.nixlore.dev>
References: <582284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582284#issuecomment-6584215709
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5f60c00`](https://github.com/Defelo/nixpkgs-review-gha/commit/5f60c005cbf4fa124091567bfe7aa21cedc453a6))

Command: `nixpkgs-review pr 582284 -a lemmy-server.tests`
Commit: [`4bb04438bbb245b6a4d089c0b1725c756bec52be`](https://github.com/NixOS/nixpkgs/commit/4bb04438bbb245b6a4d089c0b1725c756bec52be) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4bb04438bbb245b6a4d089c0b1725c756bec52be..pull/582284/head))
Merge: [`a04127d375baece81a67598d2402a457c9daeb51`](https://github.com/NixOS/nixpkgs/commit/a04127d375baece81a67598d2402a457c9daeb51)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/41475281346/attempts/2

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 3 packages built:

- lemmy-server
- lemmy-server.tests.lemmy-server
- lemmy-ui

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- lemmy-server.tests.lemmy-server

  :white_check_mark: 2 packages built:

- lemmy-server
- lemmy-ui

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- lemmy-server
- lemmy-ui
