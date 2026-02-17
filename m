From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Revert]: "nixos/traefik: refactor" due to issues with complex configurations and failing testcases.
Date: Tue, 17 Feb 2026 15:01:48 +0000
Message-ID: <490920.c3915233837@nixpkgs.nixlore.dev>
In-Reply-To: <490920@nixpkgs.nixlore.dev>
References: <490920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490920#issuecomment-3915233837
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is very annoying since I spent quite some time to migrate this (especially finding the bug that this revert is trying to fix), and now we're breaking things again. I assume I'll have to re-revert things on my end again soon.

I understand that I'm on unstable but going back and forth is not normal.

edit: Even when reverting my changes my Treafik setup is still broken since this revert
