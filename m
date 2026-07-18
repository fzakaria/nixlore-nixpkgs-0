From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freedoom: look up wads in nix store
Date: Sat, 18 Jul 2026 18:05:26 +0000
Message-ID: <527981.c5012345360@nixpkgs.nixlore.dev>
In-Reply-To: <527981@nixpkgs.nixlore.dev>
References: <527981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527981#issuecomment-5012345360
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> does this block the ability to add custom wads? (i'm not very familiar with doom)

It's still possible to set your own `DOOMWADPATH` since this only changes the default. (Though `freedoom` is a specific wad so it makes little sense to do so with this package.)
