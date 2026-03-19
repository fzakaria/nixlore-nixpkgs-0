From: "OldUser101" <OldUser101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noctalia-shell: 4.6.7 -> 4.7.1
Date: Thu, 19 Mar 2026 20:59:11 +0000
Message-ID: <501377.c4093255821@nixpkgs.nixlore.dev>
In-Reply-To: <501377@nixpkgs.nixlore.dev>
References: <501377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501377#issuecomment-4093255821
X-GitHub-Login: OldUser101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Audio: Native Pipewire spectrum (no external Cava needed)
> 
> Are we depending on cava anywhere and if so can we drop it?

It's still referenced in some source files upstream, though it seems to work fine without it. I'll leave the option present, but disabled by default.
