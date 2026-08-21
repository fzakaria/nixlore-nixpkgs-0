From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hyprmod: init at 0.4.0
Date: Fri, 21 Aug 2026 20:14:53 +0000
Message-ID: <505419.c5374845959@nixpkgs.nixlore.dev>
In-Reply-To: <505419@nixpkgs.nixlore.dev>
References: <505419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505419#issuecomment-5374845959
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * hyprmod's closure is 1.0 GiB, mostly `glib-dev` / `gobject-introspection-dev` / `gettext` landing in the wrapper PATH through `gappsWrapperArgs`. looks endemic to GTK+python packages here rather than specific to this PR, so I left it alone

Common issue. I think it can be worked around by using the out output of some python packages explicitly. see https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/em/emote/package.nix#L49-L51

Lets do that in another PR. We can also do the updates there.
