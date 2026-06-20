From: "marienz" <marienz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-poral: remove broken NIX_XDG_DESKTOP_PORTAL_DIR patch
Date: Sat, 20 Jun 2026 01:57:40 +0000
Message-ID: <529088.c4755980382@nixpkgs.nixlore.dev>
In-Reply-To: <529088@nixpkgs.nixlore.dev>
References: <529088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529088#issuecomment-4755980382
X-GitHub-Login: marienz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 128 results

Many set `NIX_XDG_DESKTOP_PORTAL_DIR` to paths that should be fine and/or are forks of home-manager (I think most of these won't break). But there are enough that there's probably at least one that does break (and even if it doesn't break they might appreciate a changelog entry telling them they can stop setting this).

Migration path would be either "move the portals to a location found via XDG_DATA_DIRS", "add an entry to XDG_DATA_DIRS", or as a last resort "set XDG_DESKTOP_PORTAL_DIR instead".
