From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mutter: mutter: client-triggered use-after-free in wayland color-management icc image description path
Date: Tue, 13 Oct 2026 19:22:36 +0000
Message-ID: <573678.c6153368150@nixpkgs.nixlore.dev>
In-Reply-To: <573678@nixpkgs.nixlore.dev>
References: <573678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/573678#issuecomment-6153368150
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mutter 50.5 is not affected FWICT. The patch got backported: https://gitlab.gnome.org/GNOME/mutter/-/commit/2a65d1c4b84289c8c917abf42608e18845848821.

So for GNOME:

- No action needed for 26.05 because we're already on mutter 50.5 there
- Opened a PR to update mutter to 50.5 on unstable while we wait for 51.0: https://github.com/NixOS/nixpkgs/pull/573727

The rest is for the Pantheon team to fix.
