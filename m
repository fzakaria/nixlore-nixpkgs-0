From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitignore: add AGENTS.md and CLAUDE.md
Date: Wed, 22 Jul 2026 12:04:21 +0000
Message-ID: <544374.c5045544029@nixpkgs.nixlore.dev>
In-Reply-To: <544374@nixpkgs.nixlore.dev>
References: <544374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544374#issuecomment-5045544029
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe an other approach could be to turn .gitignore into allowlist per default.

I do so for my own projects, but for something like nixpkgs, we use far more than just `.nix` files and it would get unwieldy. But if you think you have a better solution, feel free to make your own PR.

> The differentiation between llm assistance and vibe coding is arbitrary.

Correct, those arbitrary decisions are called "contributing standards" and they are outlined in `CONTRIBUTING.md`. Feel free to [read it](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy).
