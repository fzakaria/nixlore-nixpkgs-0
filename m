From: "maxhbr" <maxhbr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright-cli: init at 0.1.1
Date: Mon, 09 Mar 2026 10:23:37 +0000
Message-ID: <490230.c4022709709@nixpkgs.nixlore.dev>
In-Reply-To: <490230@nixpkgs.nixlore.dev>
References: <490230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490230#issuecomment-4022709709
X-GitHub-Login: maxhbr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works for me on NixOS and I configured the skill for the tools via home-manager:

```
        programs.opencode.skills.playwright-cli = "${playwright-cli.src}/skills/playwright-cli";
        programs.claude-code.skills.playwright-cli = "${playwright-cli.src}/skills/playwright-cli";
        programs.codex.skills.playwright-cli = "${playwright-cli.src}/skills/playwright-cli";
```
