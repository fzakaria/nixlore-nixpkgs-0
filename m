From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] SDL_compat: rename to it's real name, remove underscore, remove capitals
Date: Wed, 20 May 2026 10:38:09 +0000
Message-ID: <522006.c4497488906@nixpkgs.nixlore.dev>
In-Reply-To: <522006@nixpkgs.nixlore.dev>
References: <522006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522006#issuecomment-4497488906
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to be honest, i don't quite see the need to rush. We can't merge this before branch-off anymore, unless the alias is non-warning in 26.05 (i.e. the alias is in `all-packages.nix`).

The only concern i would have is potential merge conflicts on backports from master to 26.05, which would be alleviated by an alias in `all-packages.nix` until branch-off (and then a warning alias on unstable). I am not sure whether we are actually allowed to put new alias entries into `all-packages.nix` though.

Also fyi, CI is failing currently
