From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3-image: 3.2.6 -> 3.4.0, fix compilation with stb
Date: Fri, 23 Jan 2026 17:20:45 +0000
Message-ID: <482633.c3791369891@nixpkgs.nixlore.dev>
In-Reply-To: <482633@nixpkgs.nixlore.dev>
References: <482633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482633#issuecomment-3791369891
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update commit should contain the libpng fix otherwise it doesn't build so it will be harder to bisect in the future.

> I'm not sure if we should leave stb enabled by default

The upstream uses stb by default but I don't have a strong opinion on that, up to you.
