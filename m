From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boehmgc: Fix support for multiple flags in CFLAGS_EXTRAS
Date: Wed, 10 Sep 2025 05:05:21 +0000
Message-ID: <441438.r3204431309@nixpkgs.nixlore.dev>
In-Reply-To: <441438@nixpkgs.nixlore.dev>
References: <441438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441438#pullrequestreview-3204431309
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'll test this when I get home, but this _looks_ right to me. Could use [`appendToVar`](https://nixos.org/manual/nixpkgs/unstable/#fun-appendToVar) instead of raw bash.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
