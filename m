From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash-supergenpass: 0-unstable-2024-03-24 -> 0-unstable-2026-04-09
Date: Thu, 09 Apr 2026 10:48:30 +0000
Message-ID: <508263.r4081642345@nixpkgs.nixlore.dev>
In-Reply-To: <508263@nixpkgs.nixlore.dev>
References: <508263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508263#pullrequestreview-4081642345
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This adds clipboard support and needs xsel and wl-copy https://github.com/lanzz/bash-supergenpass/commit/84703da076ca593b39ddeaadb407f6a05fea9924

It'd be nice if this was configurable with something like `withClipboard ? true`
