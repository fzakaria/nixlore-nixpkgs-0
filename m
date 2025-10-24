From: "jasonxue1" <jasonxue1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccusage: init at 18.0.11
Date: Fri, 24 Oct 2025 11:16:55 +0000
Message-ID: <453892.c3442584795@nixpkgs.nixlore.dev>
In-Reply-To: <453892@nixpkgs.nixlore.dev>
References: <453892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453892#issuecomment-3442584795
X-GitHub-Login: jasonxue1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 453892`
Commit: [`a4e55f924155b5c26441428c3ed389567fd75c27`](https://github.com/NixOS/nixpkgs/commit/a4e55f924155b5c26441428c3ed389567fd75c27) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a4e55f924155b5c26441428c3ed389567fd75c27..pull/453892/head))
Merge: [`4c33ff1b7e7b85d0d826427e144a1cb18567a461`](https://github.com/NixOS/nixpkgs/commit/4c33ff1b7e7b85d0d826427e144a1cb18567a461)

Logs: https://github.com/jasonxue1/nixpkgs-review-gha/actions/runs/18777815699

---
### `x86_64-linux`

  :x: 1 package failed to build:

- ccusage

---
### `aarch64-linux`

  :x: 1 package failed to build:

- ccusage

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- ccusage

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- ccusage

---

Error logs: `aarch64-darwin`

ccusage
<pre>│
└─ Running...
│
└─ Running...
│
└─ Running...
│
└─ Running...
│
└─ Running...
│
└─ Running...
│
└─ Running...
│
└─ Running...
└─ Failed in 2.4s at /nix/build/nix-6434-3270412110/source/apps/ccusage
/nix/build/nix-6434-3270412110/source/apps/ccusage:
 ERR_PNPM_RECURSIVE_RUN_FIRST_FAIL  ccusage@17.1.3 build: `tsdown`
Exit status 1</pre>
