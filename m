From: "flashonfire" <flashonfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-authentication-service: fix cross compilation
Date: Sat, 09 May 2026 16:57:14 +0000
Message-ID: <518426.c4413053584@nixpkgs.nixlore.dev>
In-Reply-To: <518426@nixpkgs.nixlore.dev>
References: <518426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518426#issuecomment-4413053584
X-GitHub-Login: flashonfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The darwin failures are due to a failing dependency (open-policy-agent)

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 518426`
Commit: [`b35ccea051c8e1193e322640c879bc8484634846`](https://github.com/NixOS/nixpkgs/commit/b35ccea051c8e1193e322640c879bc8484634846) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b35ccea051c8e1193e322640c879bc8484634846..pull/518426/head))
Merge: [`9f16252e51ada65cbba7b982d63298665b80db83`](https://github.com/NixOS/nixpkgs/commit/9f16252e51ada65cbba7b982d63298665b80db83)

Logs: https://github.com/flashonfire/nixpkgs-review-gha/actions/runs/25605404914

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- matrix-authentication-service
- tests.config-nix-unit

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- matrix-authentication-service
- tests.config-nix-unit

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- matrix-authentication-service

  :white_check_mark: 1 package built:

- tests.config-nix-unit

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- matrix-authentication-service

  :white_check_mark: 1 package built:

- tests.config-nix-unit
