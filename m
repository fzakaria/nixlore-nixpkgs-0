From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/fuse: disable by default
Date: Fri, 05 Jun 2026 21:57:27 +0000
Message-ID: <528369.c4635872835@nixpkgs.nixlore.dev>
In-Reply-To: <528369@nixpkgs.nixlore.dev>
References: <528369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528369#issuecomment-4635872835
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> gocryptfs @prusnak @flokli
> 
>     * enabled fuse in the test, maybe you'd want `programs.gocryptfs` instead?

It might be a bit excessive to do new `programs.*` for everything that uses fuse.

I guess it's fair to assume most interactive graphical systems get fuse enabled (via gvfs, flatpak etc) anyways, and for those who don't, users can interpret the error messages and quickly realize they need to enable fuse. The same applies to quickly `nix-shell`ing in any fuse tool on a system without it enabled.

Can we check things on the Plasma equivalent, and enable it for KDE users as well?
