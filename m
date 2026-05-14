From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovimUtils.buildNeovimPlugin: fix lua c modules
Date: Thu, 14 May 2026 13:54:24 +0000
Message-ID: <519733.c4451300327@nixpkgs.nixlore.dev>
In-Reply-To: <519733@nixpkgs.nixlore.dev>
References: <519733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519733#issuecomment-4451300327
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change makes sense to me (I've had a similar concern with avante.nvim).

> Only small concern I would have is anyone externally manually referencing old install locations and might technically be a surprising breaking change if they had workarounds implemented that no longer work and break. Not sure if it's enough of a concern to prevent merging before release cutoff. (Will let others weigh in on that)

I am skeptical this is a real concern (or it might impact one person). Rather than a technical change with side effects (overriding `postInstall` is annoying in its own way), if we worry about this, I would rather add a mention in the release notes. I think it's ok doing nothing for such a niche scenario.
