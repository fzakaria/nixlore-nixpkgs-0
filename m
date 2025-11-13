From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.langgraph-runtime-inmem: 0.14.1 -> 0.18.0
Date: Thu, 13 Nov 2025 18:29:14 +0000
Message-ID: <461295.c3529142328@nixpkgs.nixlore.dev>
In-Reply-To: <461295@nixpkgs.nixlore.dev>
References: <461295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461295#issuecomment-3529142328
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 461295`
Commit: `d108abe9b81b5f01f0b7c0f3b8c94fc182890281`

---
### `aarch64-darwin`

  :x: 8 packages failed to build:

- langgraph-cli (python313Packages.langgraph-cli)
- langgraph-cli.dist (python313Packages.langgraph-cli.dist)
- python312Packages.langgraph-cli
- python312Packages.langgraph-cli.dist
- python312Packages.langgraph-runtime-inmem
- python312Packages.langgraph-runtime-inmem.dist
- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-runtime-inmem.dist

---
Broken due to Pyarrow failing at the `importsCheckPhase`
