From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] gnome-color-manager: use wrapGAppsHook3, enable structuredAttrs
Date: Wed, 04 Nov 2026 11:18:31 +0000
Message-ID: <583145.r5767384272@nixpkgs.nixlore.dev>
In-Reply-To: <583145@nixpkgs.nixlore.dev>
References: <583145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583145#pullrequestreview-5767384272
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Change should be acceptable for the release
- Verified that `gnome-color-manager` builds on `x86_64-linux`
- Verified basic functionality of all binaries in `$out/bin` except `gcm-inspect`, which seems to only work on X11 (and that's not a regression)

Reviewed-by: thunze <thunze@users.noreply.github.com>
