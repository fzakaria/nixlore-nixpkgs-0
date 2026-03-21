From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: add nautilus to systemPackages
Date: Sat, 21 Mar 2026 14:49:33 +0000
Message-ID: <461501.c4103485742@nixpkgs.nixlore.dev>
In-Reply-To: <461501@nixpkgs.nixlore.dev>
References: <461501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461501#issuecomment-4103485742
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe it may be better to add a `xdg.portal.gnome.enable` option which adds `nautilus` as well instead of having this logic special-cased inside the niri module. That way also other users would benefit from this. WDYT?
