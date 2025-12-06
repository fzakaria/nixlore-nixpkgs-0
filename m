From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] claude-code: 2.0.59 -> 2.0.61
Date: Sat, 06 Dec 2025 19:25:41 +0000
Message-ID: <468505.c3620998801@nixpkgs.nixlore.dev>
In-Reply-To: <468505@nixpkgs.nixlore.dev>
References: <468505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468505#issuecomment-3620998801
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix the update script for claude-code

You can run this script to update packages in the future
```sh
nix-shell maintainers/scripts/update.nix --argstr commit true --arg predicate '(path: pkg: builtins.elem path [["claude-code"] ["vscode-extensions" "anthropic" "claude-code"]])'
```
