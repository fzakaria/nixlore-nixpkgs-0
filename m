From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport staging-25.11] GNOME 49.2
Date: Sat, 06 Dec 2025 10:51:58 +0000
Message-ID: <466980.c3619909689@nixpkgs.nixlore.dev>
In-Reply-To: <466980@nixpkgs.nixlore.dev>
References: <466980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466980#issuecomment-3619909689
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nothing urgent, given that noone has merged it yet? Context: PR #468267

I think it just slipped through the cracks.

While the [issue](https://gitlab.gnome.org/GNOME/gnome-shell/-/issues/8738) referenced in the original PR (https://github.com/NixOS/nixpkgs/pull/465616) has been resolved via `gnome-shell: 49.1 → 49.2` in #465736, there's apparently a regression in glib 2.86.1 that makes Nautilus unusable in certain situations (see https://github.com/NixOS/nixpkgs/issues/464240#issuecomment-3571671190). This would be solved by `glib: 2.86.1 -> 2.86.2`  (part of this PR).

Other than that, I think it would be nice to have all GNOME 49.2 packages in 25.11, not just the ones that don't require going through staging.

cc @doronbehar
