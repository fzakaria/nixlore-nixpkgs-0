From: "WiredMic" <WiredMic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-poral: remove broken NIX_XDG_DESKTOP_PORTAL_DIR patch
Date: Sat, 20 Jun 2026 09:58:19 +0000
Message-ID: <529088.c4757249261@nixpkgs.nixlore.dev>
In-Reply-To: <529088@nixpkgs.nixlore.dev>
References: <529088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529088#issuecomment-4757249261
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made a changelog in the Backward Incompatibilities of rl-2611.section.md.
```
- The `NIX_XDG_DESKTOP_PORTAL_DIR` environment variable is no longer used in the `xdg-desktop-portal` package and is therefore no longer set in `xdg.portal` module.
  Instead the `XDG_DATA_DIRS` environment variable is used to find xdg-portals.

  If you were relying on `NIX_XDG_DESKTOP_PORTAL_DIR`, migrate by either:
  - Configuring portals declaratively via `xdg.portal.config` or
    `xdg.portal.configPackages`.
  - Moving your custom portals to a directory on `XDG_DATA_DIRS`.
```
