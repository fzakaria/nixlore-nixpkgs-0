From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chatgpt: support linux
Date: Sun, 23 Aug 2026 11:59:42 +0000
Message-ID: <551713.c5385878511@nixpkgs.nixlore.dev>
In-Reply-To: <551713@nixpkgs.nixlore.dev>
References: <551713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551713#issuecomment-5385878511
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be nice to have something like [sadjow/claude-code-nix](https://github.com/sadjow/claude-code-nix?rgh-link-date=2026-08-23T11%3A44%3A30Z), where the application updates automatically every hour and can be installed as a flake. This has proved useful with CC, where releases are frequent and u can get them right away instead of waiting for a nixpkgs' release cycle to complete (for example, right now in unstable [claude-code](https://search.nixos.org/packages?channel=unstable&query=claude#show=claude-code) is three updates behind [upstream](https://code.claude.com/docs/en/changelog).

The main goal of this PR is to add Linux support for chatgpt to nixpkgs. The update-related stuff I added is mostly there to make merging easier and keep up with upstream as much as possible, but that's not really the main goal of this PR.

If you want something more up-to-date or flexible (or with more features), you might want to check out https://github.com/numtide/llm-agents.nix or https://github.com/ilysenko/codex-desktop-linux.
