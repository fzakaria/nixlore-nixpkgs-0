From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matter-server: migrate to compatibility layer for matterjs-server
Date: Fri, 20 Nov 2026 11:41:43 +0000
Message-ID: <565383.c7038644965@nixpkgs.nixlore.dev>
In-Reply-To: <565383@nixpkgs.nixlore.dev>
References: <565383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565383#issuecomment-7038644965
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Came here from the error on my server too.

I agree with @Kranzes here. There's no point in handling state ourselves here. I agree the idea is nice but nix is ill suited for this still. And for such a low effort migration anyway, let's not complicate our (maintainer's) life and let's just ditch the now unmaintained matter-server package and module. (Unless there's a valid reason to keep them but since they're broken anyway...)
