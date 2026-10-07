From: "IanHollow" <IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: keep Darwin builds sandboxed
Date: Wed, 07 Oct 2026 15:42:07 +0000
Message-ID: <566625.c6041357861@nixpkgs.nixlore.dev>
In-Reply-To: <566625@nixpkgs.nixlore.dev>
References: <566625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566625#issuecomment-6041357861
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested commit 5ddd0e4 on aarch64-darwin with sandbox = true. A fresh local Claude Code build passed, including its version check. nixpkgs-review also passed for claude-code and claude-agent-acp.
