From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x265: Fix SIGILL on older POWER versions
Date: Mon, 29 Sep 2025 16:45:37 +0000
Message-ID: <447226.c3348025321@nixpkgs.nixlore.dev>
In-Reply-To: <447226@nixpkgs.nixlore.dev>
References: <447226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447226#issuecomment-3348025321
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These don't really test the change, since this only ever produced `SIGILL`s when using the library on hardware, and we don't have native CI for POWER of any kind, but better than nothing I guess…

ppc64:
@ofborg build pkgsCross.ppc64-elfv1.x265

ppc64le:
@ofborg build pkgsCross.powernv.x265
