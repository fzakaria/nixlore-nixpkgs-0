From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3-image: 3.2.6 -> 3.4.0, fix compilation with stb
Date: Thu, 22 Jan 2026 18:12:52 +0000
Message-ID: <482633.c3785948290@nixpkgs.nixlore.dev>
In-Reply-To: <482633@nixpkgs.nixlore.dev>
References: <482633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482633#issuecomment-3785948290
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No point in targeting `staging` with so few rebuilds, I would just wait for https://github.com/NixOS/nixpkgs/pull/479279.

> it depends on `sdl3-3.4.0`

In that case it can't be backported to stable since it's still on sdl3-3.2.x. I'm aware of at least one breaking change in sdl-3.4.0 so I wouldn't backport it unless we have a good reason to do so.
