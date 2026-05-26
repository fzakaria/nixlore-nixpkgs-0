From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llm-ollama: 0.16.0 -> 0.16.1
Date: Tue, 26 May 2026 09:41:20 +0000
Message-ID: <523092.r4362559067@nixpkgs.nixlore.dev>
In-Reply-To: <523092@nixpkgs.nixlore.dev>
References: <523092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523092#pullrequestreview-4362559067
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested locally and it works, plugin is visible on `llm plugins` correctly.
```
llm plugins
[
  {
    "name": "llm-ollama",
    "hooks": [
      "register_commands",
      "register_embedding_models",
      "register_models",
      "register_tools"
    ],
    "version": "0.16.1"
  }
]
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 523092`
Commit: `69c4b8d329278b7af2b3d7df612aa881fe8332ac`

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.llm-ollama
- python313Packages.llm-ollama.dist
- python314Packages.llm-ollama
- python314Packages.llm-ollama.dist

Reviewed-by: Erethon <Erethon@users.noreply.github.com>
