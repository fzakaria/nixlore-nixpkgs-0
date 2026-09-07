From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wordpress: auto migrate database
Date: Mon, 07 Sep 2026 19:32:37 +0000
Message-ID: <559092.c5574923359@nixpkgs.nixlore.dev>
In-Reply-To: <559092@nixpkgs.nixlore.dev>
References: <559092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559092#issuecomment-5574923359
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@onny Did you mean to tag me as a reviewer here? I don't have any history working on this (and personally prefer to keep wordpress itself out of /nix/store where I still need to operate it).

> Otherwise migrations will be manually triggered as soon as even an unauthenticated user visits /wp-admin and clicks on migrate databases.

If that's problematic, the concern should probably be raised upstream as well, unless this is nixos-specific?
