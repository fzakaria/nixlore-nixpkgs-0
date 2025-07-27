From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-25.05] tailscale: disable flaky tests; misc. cleanup
Date: Sun, 27 Jul 2025 16:06:50 +0000
Message-ID: <428837.c3124513898@nixpkgs.nixlore.dev>
In-Reply-To: <428837@nixpkgs.nixlore.dev>
References: <428837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428837#issuecomment-3124513898
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still has some sandboxing issues on Darwin, but they were pre-existing.

## `nixpkgs-review` result for [#428837](https://github.com/NixOS/nixpkgs/pull/428837)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 428837 `

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/16551894068

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- tailscale
- tailscale.derper
- trayscale

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- tailscale
- tailscale.derper
- trayscale

---
### `x86_64-darwin` (sandbox = false)

  :white_check_mark: 3 packages built:

- tailscale
- tailscale.derper
- trayscale

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 3 packages built:

- tailscale
- tailscale.derper
- trayscale
