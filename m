From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerdp: add sdl3 dependencies
Date: Thu, 07 Aug 2025 14:17:23 +0000
Message-ID: <431471.c3164396155@nixpkgs.nixlore.dev>
In-Reply-To: <431471@nixpkgs.nixlore.dev>
References: <431471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431471#issuecomment-3164396155
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> SDL2 is now SDL2_compat so we are in effect already using SDL3 but it obviously makes more sense to use the proper SDL3 if supported.

I'm not sure I'd want to drop `sdl2-freerdp` even if that's the case.  `xfreerdp`, `wlfreerdp`, `sdl2-freerdp` and `sdl3-freerdp` all seem to be in different states of development.  AFAICT `xfreerdp` is sort of the 'reference' implementation, `sdl3-freerdp` is the future, and the others are deprecated, but still useful for some users.
