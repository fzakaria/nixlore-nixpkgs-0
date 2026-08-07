From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] pnpm_11: 11.18.0 -> 11.20.0
Date: Fri, 07 Aug 2026 09:49:16 +0000
Message-ID: <550044.r4881763817@nixpkgs.nixlore.dev>
In-Reply-To: <550044@nixpkgs.nixlore.dev>
References: <550044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550044#pullrequestreview-4881763817
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Someone should definitely try to build all reverse dependencies before merging these, but pnpm tests seem to pass:

(note: unrelated to this PR, but `pnpm-fixup-state-db` seems to be breaking the nix review shell)

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 550044 --package pnpm_11.tests`
Commit: `def0884ed5c07c551fcbed9c889ba7ea8b839e2d`

---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- pnpm_11.tests.pnpm.pnpm-empty-lockfile
- pnpm_11.tests.pnpm.pnpm-fixup-state-db
- pnpm_11.tests.pnpm.pnpm-workspaces.legacy
- pnpm_11.tests.pnpm.pnpm-workspaces.structured
- pnpm_11.tests.pnpm.pnpm_11_v3
- pnpm_11.tests.pnpm.pnpm_11_v4
- pnpm_11.tests.version
