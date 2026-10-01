From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zuki-themes: reinit at 4.0-unstable-2026-10-01
Date: Thu, 01 Oct 2026 13:41:32 +0000
Message-ID: <568463.c5932673043@nixpkgs.nixlore.dev>
In-Reply-To: <568463@nixpkgs.nixlore.dev>
References: <568463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568463#issuecomment-5932673043
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `gtk2` option is merged upstream, so the patch is gone, `-Dgtk2=false` now does it. No release carries the option, and the README says the theme is no longer maintained, so this pins the final commit. Note that upstream removed the separate `Zuki-shell` gnome-shell theme in 3267bd71 as outdated, so it is no longer installed and the description drops `gnome-shell`. `gdk-pixbuf` and `librsvg` only served the GTK2 theme and are dropped. The four GTK themes are unaffected.
