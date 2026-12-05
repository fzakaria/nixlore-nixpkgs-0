From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL2_gfx: 1.0.4 -> 1.1.0
Date: Sat, 05 Dec 2026 11:49:38 +0000
Message-ID: <588995.r6202781651@nixpkgs.nixlore.dev>
In-Reply-To: <588995@nixpkgs.nixlore.dev>
References: <588995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588995#pullrequestreview-6202781651
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The slopification is unfortunate but we can't control the upstream. Moving to cmake build LGTM.

As an aside, I think that as the SDL team we should be only responsible for packages maintained by libsdl-org, not any lib that happens to have `SDL_` prefix (unless there is a good reason). If you agree I can open a separate PR that removes us from these packages.

Reviewed-by: marcin-serwin <marcin-serwin@users.noreply.github.com>
