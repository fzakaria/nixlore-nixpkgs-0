From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpm_*: various updates
Date: Fri, 06 Nov 2026 20:46:01 +0000
Message-ID: <569968.c6695104160@nixpkgs.nixlore.dev>
In-Reply-To: <569968@nixpkgs.nixlore.dev>
References: <569968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569968#issuecomment-6695104160
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review --package pnpm.tests`
Commit: `45c5ac5216891bbcfd535ed925aa4a0cc798aee1`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- pnpm.tests.pnpm.pnpm_11_v4

  ✅ 10 tests built:

- pnpm.tests.pnpm.opencloud.idp-web
- pnpm.tests.pnpm.pnpm_12_v4
- pnpm.tests.pnpm.pnpm_12_v5
- pnpm.tests.pnpm.pnpm_12_v5_gvs
- pnpm.tests.version
- pnpm.tests.pnpm.pnpm-fixup-state-db
- pnpm.tests.pnpm.pnpm-empty-lockfile
- pnpm.tests.pnpm.opencloud.web
- pnpm.tests.pnpm.pnpm-workspaces.legacy
- pnpm.tests.pnpm.pnpm-workspaces.structured

This is the current state.

We could propagate the current pnpm version to the fixup script to handle this just for pnpm v12. Perhaps we should also pass fetcherVersion so we can get rid of this in the future using a fetcherVersion bump
