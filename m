From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: Don't use ld.gold for powerpc64 cross
Date: Sun, 14 Sep 2025 08:24:21 +0000
Message-ID: <441709.c3289341310@nixpkgs.nixlore.dev>
In-Reply-To: <441709@nixpkgs.nixlore.dev>
References: <441709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441709#issuecomment-3289341310
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, after fixing some other packages along the way, `nix` builds fine natively with the gold linker. So this issue seems exclusive to cross I guess.
