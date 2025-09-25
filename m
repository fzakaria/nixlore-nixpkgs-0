From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.asyncua: unpin pytest-asyncio, refactor
Date: Thu, 25 Sep 2025 13:22:04 +0000
Message-ID: <444932.c3334009989@nixpkgs.nixlore.dev>
In-Reply-To: <444932@nixpkgs.nixlore.dev>
References: <444932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444932#issuecomment-3334009989
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't test on `aarch64-darwin` locally right now, but the GHA failure seems to be unrelated to the `asyncua` build. After disabling another failing networking-related test, I think this PR is good to go now.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 444932`
Commit: `668d8439f16106548e134475ac9c06cea463e718`

---
### `x86_64-darwin`

  :white_check_mark: 11 packages built:

- nixpkgs-manual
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
