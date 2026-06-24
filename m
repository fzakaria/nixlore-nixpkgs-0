From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: gate linux-kernel assertion behind oldestSupportedRelease
Date: Wed, 24 Jun 2026 01:35:32 +0000
Message-ID: <532194.c4785107844@nixpkgs.nixlore.dev>
In-Reply-To: <532194@nixpkgs.nixlore.dev>
References: <532194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532194#issuecomment-4785107844
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While this specific change is harmless, `lib.systems` should effectively be considered a core coupled part of Nixpkgs and this is definitely not the first time I’ve seen things blow up from using an incorrect version of it. This kind of mix‐and‐matching is a bug in whatever is doing it.
