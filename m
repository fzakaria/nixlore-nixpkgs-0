From: "mrjbq7" <mrjbq7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] factor-lang: 0.101 -> 0.102; Switch to pcre2; mark old versions for removal
Date: Thu, 22 Oct 2026 15:16:16 +0000
Message-ID: <573955.c6344268781@nixpkgs.nixlore.dev>
In-Reply-To: <573955@nixpkgs.nixlore.dev>
References: <573955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573955#issuecomment-6344268781
X-GitHub-Login: mrjbq7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That is correct! @mrjbq7 could you, maybe, come up with a small factor application that triggers the generation of **all** possible staging images.

Yes, but can you help me understand why (our current) runtime caching approach doesn't work for Nix? We currently store them in ``cache-directory``, which by default should be $XDG_CACHE_HOME.
