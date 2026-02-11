From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3: use yad instead of zenity to reduce closure size
Date: Wed, 11 Feb 2026 16:27:27 +0000
Message-ID: <489428.c3885531030@nixpkgs.nixlore.dev>
In-Reply-To: <489428@nixpkgs.nixlore.dev>
References: <489428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489428#issuecomment-3885531030
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with @LordGrimmauld, increasing reliance on deprecated dependencies is not worth the reduced closure size.

Also, since `yad` reports `14.1` as its version it will confuse the code relying on `SDL_get_zenity_version`.
