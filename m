From: "WiredMic" <WiredMic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-poral: remove broken NIX_XDG_DESKTOP_PORTAL_DIR patch
Date: Wed, 17 Jun 2026 08:24:44 +0000
Message-ID: <529088.c4727654651@nixpkgs.nixlore.dev>
In-Reply-To: <529088@nixpkgs.nixlore.dev>
References: <529088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529088#issuecomment-4727654651
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@marienz, when I look at the xdg-portal module I already see `environment.pathsToLink = [ "share/xdg-desktop-portal/portals" ]`

https://github.com/NixOS/nixpkgs/blob/3c7c695b00728364597fad99f329a1bf8bc73372/nixos/modules/config/xdg/portal.nix#L146
