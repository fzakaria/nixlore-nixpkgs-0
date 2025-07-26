From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] slimevr: 0.15.0 -> 0.16.0
Date: Sat, 26 Jul 2025 20:41:59 +0000
Message-ID: <428683.c3123366981@nixpkgs.nixlore.dev>
In-Reply-To: <428683@nixpkgs.nixlore.dev>
References: <428683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428683#issuecomment-3123366981
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sandboxing issues on Darwin, but it passes without sandbox and there's no record of this package having been built with the sandbox before.

## `nixpkgs-review` result for [#428683](https://github.com/NixOS/nixpkgs/pull/428683)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 428683 `

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/16543599876

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- slimevr
- slimevr-server

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- slimevr
- slimevr-server

---
### `x86_64-darwin` (sandbox = false)

  :white_check_mark: 1 package built:

- slimevr-server

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 1 package built:

- slimevr-server
