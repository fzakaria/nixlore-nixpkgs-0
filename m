From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] stuntrally: 2.7 -> 3.3, modernize, and move to by name; ogre-next: init at 3.0.0
Date: Sat, 17 Jan 2026 12:16:44 +0000
Message-ID: <445054.c3763383793@nixpkgs.nixlore.dev>
In-Reply-To: <445054@nixpkgs.nixlore.dev>
References: <445054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445054#issuecomment-3763383793
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review.

> crash on wayland kde plasma

> it works well for me on wayland with niri

SDL defaults to XWayland on some compositors. I can reproduce the crash on sway when explicitly running with wayland without wrapper:
```sh
SDL_VIDEODRIVER=wayland stuntrally3
```
