From: "dbreyfogle" <dbreyfogle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-copilot-cli: fix build by preserving original filename
Date: Fri, 20 Mar 2026 20:20:05 +0000
Message-ID: <501183.c4100758691@nixpkgs.nixlore.dev>
In-Reply-To: <501183@nixpkgs.nixlore.dev>
References: <501183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501183#issuecomment-4100758691
X-GitHub-Login: dbreyfogle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While this fixes the problem when I run copilot from my terminal (kitty) or via tmux, I still get the very same error when I run copilot within the neovim terminal. Strange.

I suspect calling from the Neovim terminal also breaks assumptions of the self-referencing logic that has been implemented upstream. Would be interesting to see if that happens in Neovim for a non-nixos/nixpkgs install as well.
