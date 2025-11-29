From: "xavwe" <xavwe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibrePlugins.epubmerge: init at 3.2.0
Date: Sat, 29 Nov 2025 21:12:23 +0000
Message-ID: <435104.c3591942404@nixpkgs.nixlore.dev>
In-Reply-To: <435104@nixpkgs.nixlore.dev>
References: <435104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435104#issuecomment-3591942404
X-GitHub-Login: xavwe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your message! I just researched  but never used `symlinkJoin` ([docs](https://nixos.org/manual/nixpkgs/unstable/#trivial-builder-symlinkJoin)).
It depends on the home manager implementation in which way we package it… 
Unfortunately the [issue](https://github.com/nix-community/home-manager/issues/6171) is currently stale…

@aguirre-matteo It seems like you were trying to implement it. Do you plan to use symlinkJoin. If you do I will update the pr…
