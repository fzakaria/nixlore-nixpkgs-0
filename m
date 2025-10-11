From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: Fix RiscV cross-compilation
Date: Sat, 11 Oct 2025 10:44:54 +0000
Message-ID: <450961.c3393193461@nixpkgs.nixlore.dev>
In-Reply-To: <450961@nixpkgs.nixlore.dev>
References: <450961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450961#issuecomment-3393193461
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suggest to use `fetchPatch` here  and get the patch directly from upstream, unless the local version has additional modifications
