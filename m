From: "ranidspace" <ranidspace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tumbler: fix gdk-pixbuf hook with SVG thumbnails
Date: Sun, 25 Oct 2026 16:58:46 +0000
Message-ID: <578895.c6400494755@nixpkgs.nixlore.dev>
In-Reply-To: <578895@nixpkgs.nixlore.dev>
References: <578895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578895#issuecomment-6400494755
X-GitHub-Login: ranidspace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also adding a comment here to ask, gdk-pixbuf is used as a setup hook when building the package, however, the binary `gdk-pixbuf-thumbnailer` included with the package is also called during runtime. Currently it works fine with it only in nativeBuildInputs, but with `strictDeps` should it be in `buildInputs` as well?
