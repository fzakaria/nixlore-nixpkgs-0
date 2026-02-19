From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ut1999: move icon to spec-compliant location
Date: Thu, 19 Feb 2026 07:43:50 +0000
Message-ID: <491957.c3925202111@nixpkgs.nixlore.dev>
In-Reply-To: <491957@nixpkgs.nixlore.dev>
References: <491957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491957#issuecomment-3925202111
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> See https://specifications.freedesktop.org/icon-theme-spec/latest/#directory_layout. Only `/usr/share/pixmaps` is, `$out/share/pixmaps` isn't. Some launchers/menus might support it (for example, rofi), but some may not (for example, fuzzel). We should always use `$out/share/icons/hicolor/<scale>/apps` instead, as that is added to `$XDG_DATA_DIRS`.

This comment^ from Aleksanaa on the linked issue already provides relevant documentation of the spec and an explanation, is there additional detail you would like from me?
