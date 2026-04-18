From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: fix permissions on seccomp helper
Date: Sat, 18 Apr 2026 09:39:52 +0000
Message-ID: <510952.c4273353105@nixpkgs.nixlore.dev>
In-Reply-To: <510952@nixpkgs.nixlore.dev>
References: <510952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510952#issuecomment-4273353105
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like we got some hash mismatches, vscode plugins sometimes do that...

```
error: hash mismatch in fixed-output derivation '/nix/store/grq6v0v8m29n0hwwjmbpvn0qfj0njg7b-anthropic-claude-code.vsix.drv':
         specified: sha256-ILNV8wZXgN+JmcoVqMn7NitdgBjEIqTHvWbE2D2WWn4=
            got:    sha256-IE0uvg5iVA9PISEyvQqeMeBdbKPMs0d/fJGXFOsI8Ts=
```
