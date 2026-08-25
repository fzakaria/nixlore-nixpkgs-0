From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdk-pixbuf: 2.44.7 -> 2.44.8
Date: Tue, 25 Aug 2026 21:17:59 +0000
Message-ID: <556525.r5024286699@nixpkgs.nixlore.dev>
In-Reply-To: <556525@nixpkgs.nixlore.dev>
References: <556525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556525#pullrequestreview-5024286699
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- PR diff LGTM
- Upstream diff looks OK. I was a little worried about https://gitlab.gnome.org/GNOME/gdk-pixbuf/-/commit/fc888665062d415f083f41c212e62e4d5bee8efc, but we're not currently building gdk-pixbuf with glycin support, so this should be fine for now.
- Verified that all of `gdk-pixbuf{,.passthru.tests}` build on `x86_64-linux`
- Verified basic functionality of the `gdk-pixbuf-thumbnailer` binary on `x86_64-linux`

Thanks!

Reviewed-by: thunze <thunze@users.noreply.github.com>
