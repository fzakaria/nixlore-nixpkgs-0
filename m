From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.asyncua: unpin pytest-asyncio, refactor
Date: Sat, 04 Oct 2025 15:27:12 +0000
Message-ID: <444932.c3368354528@nixpkgs.nixlore.dev>
In-Reply-To: <444932@nixpkgs.nixlore.dev>
References: <444932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444932#issuecomment-3368354528
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated the PR to exclude the changes that were already made in https://github.com/NixOS/nixpkgs/commit/59c0e446b3de3423071b36c01ad06be6cdfe6302 and https://github.com/NixOS/nixpkgs/commit/5a7943b575948158ee835893a84756e42b081c04.

Skipped the extra darwin stuff this time because Hydra apparently doesn't have a problem building the package.

cc @fabaff because you merged both of the above commits

## `nixpkgs-review` result for [#444932](https://github.com/NixOS/nixpkgs/pull/444932)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 444932`
Commit: [`8501a2da6bd6dff4191671be823b3cd7e9dac41e`](https://github.com/NixOS/nixpkgs/commit/8501a2da6bd6dff4191671be823b3cd7e9dac41e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8501a2da6bd6dff4191671be823b3cd7e9dac41e..pull/444932/head))
Merge: [`07db2a942b886a951609e5a8606bb2fc5f88d4df`](https://github.com/NixOS/nixpkgs/commit/07db2a942b886a951609e5a8606bb2fc5f88d4df)

Logs: https://github.com/thunze/nixpkgs-review-gha/actions/runs/18245855180

---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- opcua-client-gui
- opcua-client-gui.dist
- python312Packages.asyncua
- python312Packages.asyncua.dist
- python312Packages.opcua-widgets
- python312Packages.opcua-widgets.dist
- python313Packages.asyncua
- python313Packages.asyncua.dist
- python313Packages.opcua-widgets
- python313Packages.opcua-widgets.dist

---
### `aarch64-linux`

  :white_check_mark: 10 packages built:

- opcua-client-gui
- opcua-client-gui.dist
- python312Packages.asyncua
- python312Packages.asyncua.dist
- python312Packages.opcua-widgets
- python312Packages.opcua-widgets.dist
- python313Packages.asyncua
- python313Packages.asyncua.dist
- python313Packages.opcua-widgets
- python313Packages.opcua-widgets.dist
