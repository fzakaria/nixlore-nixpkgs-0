From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] appstream: 1.1.3 -> 1.2.3
Date: Sat, 05 Sep 2026 19:03:52 +0000
Message-ID: <560255.c5554105329@nixpkgs.nixlore.dev>
In-Reply-To: <560255@nixpkgs.nixlore.dev>
References: <560255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560255#issuecomment-5554105329
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

breaks libadwaita tests. lets wait on https://gitlab.gnome.org/GNOME/libadwaita/-/work_items/1161. it's just tests, but there's no rush here. if there's a merged pr we can fetch the patch.

edit: with gnome 51, libadwaita is switching over to ministream instead of appstream anyway, so let's just ignore it. there doesn't seem to be a point in waiting for upstream to fix something they no longer use.
