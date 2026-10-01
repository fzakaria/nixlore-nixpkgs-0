From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amber-theme: reinit at 3.38-1-unstable-2026-10-01
Date: Thu, 01 Oct 2026 13:41:30 +0000
Message-ID: <568464.c5932672614@nixpkgs.nixlore.dev>
In-Reply-To: <568464@nixpkgs.nixlore.dev>
References: <568464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568464#issuecomment-5932672614
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `gtk2` option is merged upstream, so the patch is gone, `-Dgtk2=false` now does it. No release carries the option, and the README says the theme is no longer maintained, so this pins the final commit. That also picks up the nine commits since v3.38-1 from 2021, which add a GTK4 theme and newer gnome-shell assets, nothing is removed. `gdk-pixbuf` and `librsvg` only served the GTK2 theme and are dropped.
