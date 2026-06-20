From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libultrahdr: fix tests on big-endian
Date: Sat, 20 Jun 2026 08:20:44 +0000
Message-ID: <533532.c4756988624@nixpkgs.nixlore.dev>
In-Reply-To: <533532@nixpkgs.nixlore.dev>
References: <533532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533532#issuecomment-4756988624
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The other PR is the only reason that this is even an issue, because there is not a single BE target in the allowed platforms before the CMake patch you want to pull in, and building on BE regardless by ignoring `meta.platforms` will get you rejected by CMake, so adding the commit to that PR would've made more sense to me tbh.
