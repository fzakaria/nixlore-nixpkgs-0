From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stilo-themes: reinit at 4.0
Date: Thu, 01 Oct 2026 13:41:27 +0000
Message-ID: <568462.c5932671754@nixpkgs.nixlore.dev>
In-Reply-To: <568462@nixpkgs.nixlore.dev>
References: <568462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568462#issuecomment-5932671754
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `gtk2` option is merged upstream, so the patch is gone, `-Dgtk2=false` now does it. No release carries the option though: the newest tag is from 2022 and the README says the theme is no longer maintained, so this pins the final commit rather than waiting for a release. `gdk-pixbuf` and `librsvg` only served the GTK2 theme and are dropped. The output is unchanged apart from the GTK2 themes being absent.
