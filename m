From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pypy: fix installPhase
Date: Mon, 15 Sep 2025 16:54:36 +0000
Message-ID: <442224.c3293091442@nixpkgs.nixlore.dev>
In-Reply-To: <442224@nixpkgs.nixlore.dev>
References: <442224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442224#issuecomment-3293091442
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should gen sysconfigdata by ourself, or wait for upstream change?

Debian use their own scripts generating sysconfigdata: https://sources.debian.org/src/pypy3/7.3.20%2Bdfsg-3/debian/scripts/gen-sysconfigdata.sh
