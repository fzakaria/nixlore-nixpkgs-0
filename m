From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.buildLuarocksPackages: build package BEFORE testing package
Date: Wed, 25 Feb 2026 23:33:26 +0000
Message-ID: <448444.c3962899365@nixpkgs.nixlore.dev>
In-Reply-To: <448444@nixpkgs.nixlore.dev>
References: <448444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448444#issuecomment-3962899365
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

converted to draft until we decide if we want the second commit or just the first one.

Personally I would prefer to add just the first one, I feel it is cleaner to just build to `$out` in `buildPhase` because the tool does not let us easily split it up, requiring a whole `addPathForLuarocksTree` helper function to do it properly.
