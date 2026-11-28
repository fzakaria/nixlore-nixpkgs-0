From: "VTimofeenko" <VTimofeenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.snowflake-cli: allow building in the sandbox on Darwin
Date: Sat, 28 Nov 2026 03:06:20 +0000
Message-ID: <594284.r6095332047@nixpkgs.nixlore.dev>
In-Reply-To: <594284@nixpkgs.nixlore.dev>
References: <594284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594284#pullrequestreview-6095332047
X-GitHub-Login: VTimofeenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Verified the sandboxed Darwin build via `nixpkgs-review-gha` (which I will be honest, I was not aware of but will start using for Darwin which I don't have a runner for), LGTM!

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 594284`
Commit: [`2b9f8fb5a8503394dfcb4d91dcc87dd02fb0089f`](https://github.com/NixOS/nixpkgs/commit/2b9f8fb5a8503394dfcb4d91dcc87dd02fb0089f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2b9f8fb5a8503394dfcb4d91dcc87dd02fb0089f..pull/594284/head))
Merge: [`b7e00e351d9e2a86959872a3299ed0a015ff5c08`](https://github.com/NixOS/nixpkgs/commit/b7e00e351d9e2a86959872a3299ed0a015ff5c08)

Logs: https://github.com/VTimofeenko/nixpkgs-review-gha/actions/runs/46099561875/attempts/1

---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- snowflake-cli

Reviewed-by: VTimofeenko <VTimofeenko@users.noreply.github.com>
