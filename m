From: "Krutonium" <Krutonium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: allow configuration of bitness of loaded extest
Date: Fri, 30 Oct 2026 21:07:42 +0000
Message-ID: <520162.c6533482284@nixpkgs.nixlore.dev>
In-Reply-To: <520162@nixpkgs.nixlore.dev>
References: <520162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520162#issuecomment-6533482284
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even with Steam going fully 64 bit itself; there are still 32 bit libraries that will be required for some steam games, so a full 64 bit only Steam likely breaks stuff eventually. That said it looks likely that *the next* Steam Stable is likely to be the 64 bit release, so only building this as a 64 bit binary at that point would make sense.
