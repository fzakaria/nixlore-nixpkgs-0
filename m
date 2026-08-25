From: "MarkusZoppelt" <MarkusZoppelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `$out/skills` vs `$out/share/$pname/skills`
Date: Tue, 25 Aug 2026 07:07:14 +0000
Message-ID: <547426.c5406775255@nixpkgs.nixlore.dev>
In-Reply-To: <547426@nixpkgs.nixlore.dev>
References: <547426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/547426#issuecomment-5406775255
X-GitHub-Login: MarkusZoppelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[numtide/llm-agents.nix](https://github.com/numtide/llm-agents.nix) already ships a lot of agent packages and consistently puts bundled skills at `$out/share/$pname/skills`

(e.g. [agent-browser](https://github.com/numtide/llm-agents.nix/blob/main/packages/agent-browser/package.nix), [hermes-agent](https://github.com/numtide/llm-agents.nix/blob/main/packages/hermes-agent/package.nix)).

[hunk](https://github.com/numtide/llm-agents.nix/blob/main/packages/hunk/package.nix) still uses `$out/skills` so the binary can find `skills/hunk-review/SKILL.md`.                
                                   

Useful prior art, even if we settle on `$out/share/skills/$pname` here.
