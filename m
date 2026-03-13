From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphite: 0-unstable-2026-01-27 -> 0-unstable-2026-03-13
Date: Fri, 13 Mar 2026 12:52:19 +0000
Message-ID: <488364.rc2931019972@nixpkgs.nixlore.dev>
In-Reply-To: <488364@nixpkgs.nixlore.dev>
References: <488364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488364#discussion_r2931019972
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphite/update.sh b/pkgs/by-name/gr/graphite/update.sh
> @@ -0,0 +1,85 @@
> +#!/usr/bin/env nix-shell

Did you check if you could just get away with `nix-update`?

That's already capable of fetching commit from latest rev on $branch (AFAIU) and update npmdeps/cargodeps/srcs.
