From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aliases: remove old throwing lua and writers aliases
Date: Wed, 03 Dec 2025 12:35:25 +0000
Message-ID: <456468.c3606655329@nixpkgs.nixlore.dev>
In-Reply-To: <456468@nixpkgs.nixlore.dev>
References: <456468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456468#issuecomment-3606655329
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe some scripts exist to get rid of old aliases. Does this mean we should keep those aliases in a separate file to help that script ? in which case we might want to keep lua-modules/aliases.nix

Well, these scripts have never been run, so it's not like we would be breaking anything in practice. We did run them recently, but if everything works out fine, this might have been the last time to do so. The intent is to implement "structured aliases" which would automate the removal without such scripts - and in that case, all the infrastructure here would go away anyway.

> it's enough for me to approve this PR

OK, will merge, thanks!
