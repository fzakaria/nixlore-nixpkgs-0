From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] girara,zathuraPkgs: cleanup and modernize
Date: Sun, 01 Nov 2026 04:34:25 +0000
Message-ID: <568046.c6553457079@nixpkgs.nixlore.dev>
In-Reply-To: <568046@nixpkgs.nixlore.dev>
References: <568046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568046#issuecomment-6553457079
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I want to merge, but first I don't understand why was `gtk-mac-integration` removed.

As far as I can tell, `gtk-mac-integration` is a gtk3 (or gtk2) thing, considering it defaults to gtk3 and there is no gtk4 version exposed. I don't have a mac to test, so if there's any regressions associated with removing this, please let me know and I'll add it back.

Also, on further inspection, it appears to not support gtk4: https://gitlab.gnome.org/GNOME/gtk-mac-integration
