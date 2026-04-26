From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Standardize User-Agent format for all fetchers in nixpkgs
Date: Sun, 26 Apr 2026 05:06:30 +0000
Message-ID: <513006.c4321303061@nixpkgs.nixlore.dev>
In-Reply-To: <513006@nixpkgs.nixlore.dev>
References: <513006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513006#issuecomment-4321303061
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By the way, `fetchurl` already uses `curl/‹version› Nixpkgs/‹version›`.

Yep, also `fetchItchIo` already has a user agent in the format `Python/<py-version> Nixpkgs/<nixpkgsVersion>`, but standardizing this across nixpkgs is probably better for consistency.
