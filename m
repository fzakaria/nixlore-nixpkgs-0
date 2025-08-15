From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zero-cache: init
Date: Fri, 15 Aug 2025 15:13:36 +0000
Message-ID: <433873.c3191742674@nixpkgs.nixlore.dev>
In-Reply-To: <433873@nixpkgs.nixlore.dev>
References: <433873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433873#issuecomment-3191742674
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So should I make a single package (zero-cache) that includes litestream. Or two packages? I ask because litestream is a [fork](https://github.com/rocicorp/litestream) of the original one, and I feel like packaging it wouldn't make sense.

it would make sense only if it wasn't packaged in Nixpkgs before (I haven't looked up). if those are unpackaged, consider following `pkgs/README.md` on how to create a package. no need to open a new PR, just add them here.

general note: every commit should work on its own. new maintainer(s) should be added _before_ new package(s), and new package(s) should be added _before_ new module(s). follow this order.

ah yeah, both modules and packages need `meta.maintainers` set, see the aforementioned docs.

btw, why a fork and not the original program?
