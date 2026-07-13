From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh-artisan: init at 0-unstable-2025-12-08
Date: Mon, 13 Jul 2026 07:08:54 +0000
Message-ID: <526144.rc3568659813@nixpkgs.nixlore.dev>
In-Reply-To: <526144.rc3568446712@nixpkgs.nixlore.dev>
References: <526144@nixpkgs.nixlore.dev> <526144.rc3568446712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526144#discussion_r3568659813
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zs/zsh-artisan/package.nix b/pkgs/by-name/zs/zsh-artisan/package.nix

AFAIK, attribute ordering is not in the contributing docs. We actually had a conversation about this recently in the nixfmt issue tracker: https://github.com/NixOS/nixfmt/issues/428.

I can't say it better than @MattSturgeon already did:

> Anything beyond lexicographic ordering[1](https://github.com/NixOS/nixfmt/issues/428#user-content-fn-1-83be74ceca9aa06444c671a0c2892af4) is usually either subjective or hard to encode into a sane algorithm beyond "what feels intuitive".
