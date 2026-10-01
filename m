From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lemon-graph: fix build with C++20
Date: Thu, 01 Oct 2026 10:15:00 +0000
Message-ID: <568934.c5929329031@nixpkgs.nixlore.dev>
In-Reply-To: <568934@nixpkgs.nixlore.dev>
References: <568934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568934#issuecomment-5929329031
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a0a3a8d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a0a3a8d4d39bb1d3194f269c61a9b7e3ef2e8bb9))

Command: `nixpkgs-review pr 568934`
Commit: [`e31d5c2266e7c238fae955cea4b336fe5e7f8333`](https://github.com/NixOS/nixpkgs/commit/e31d5c2266e7c238fae955cea4b336fe5e7f8333) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e31d5c2266e7c238fae955cea4b336fe5e7f8333..pull/568934/head))
Merge: [`9c4f9ffad799d2c391ba15624adab6e1cb2dac2e`](https://github.com/NixOS/nixpkgs/commit/9c4f9ffad799d2c391ba15624adab6e1cb2dac2e)

Triggered by @carlossless (498906)
Logs: https://github.com/carlossless/nixpkgs-review-gha/actions/runs/36836200229/attempts/1

---
### `x86_64-linux`
:x: 2 packages still failing to build (also failed on master):

- openroad
- librelane
:white_check_mark: 3 packages built:

- lemon-graph
- coloquinte
- openmvg

---
### `aarch64-linux`
:x: 2 packages still failing to build (also failed on master):

- openroad
- librelane
:white_check_mark: 3 packages built:

- lemon-graph
- coloquinte
- openmvg

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package still failing to build (also failed on master):

- openroad
:white_check_mark: 2 packages built:

- lemon-graph
- openmvg
