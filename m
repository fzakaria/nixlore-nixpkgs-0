From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aliases: remove old throwing lua and writers aliases
Date: Sun, 30 Nov 2025 16:37:47 +0000
Message-ID: <456468.c3592804808@nixpkgs.nixlore.dev>
In-Reply-To: <456468@nixpkgs.nixlore.dev>
References: <456468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456468#issuecomment-3592804808
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I guess this is a question of philosophy. Without any aliases - this would be dead code, because it's unused. Personally, I'm trying to prune dead code aggressively, we can still introduce it later if we need it.
