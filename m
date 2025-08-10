From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] calamares: 3.3.13 -> 3.4.0, qt6-ize, clean up
Date: Sun, 10 Aug 2025 20:09:51 +0000
Message-ID: <430636.r3103733551@nixpkgs.nixlore.dev>
In-Reply-To: <430636@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636#pullrequestreview-3103733551
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. Only thing not working now is keyboard changes on plasma6, but that's a harder issue to solve and probably needs better upstream support.
- locale1 doesn't work because `Failed to set keymap: Changing system settings via systemd is not supported on NixOS.`
- calamares kwin doesn't work because the kwin keyboard apply function checks root dirs (`/root/.config`) (and regardless `~/.config/kxkbrc` doesn't exist by default)

Reviewed-by: vlinkz <vlinkz@users.noreply.github.com>
