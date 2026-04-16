From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] {zig, zls}: add 0.16.0 versions; default to v0.16.0
Date: Thu, 16 Apr 2026 23:49:08 +0000
Message-ID: <509719.c4264196338@nixpkgs.nixlore.dev>
In-Reply-To: <509719@nixpkgs.nixlore.dev>
References: <509719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509719#issuecomment-4264196338
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the review runs!

I pinned zig to zig_0_15 for packages that require 0.15.
This should fix most of the failing builds.

However, `odiff` and `river-ultitile` seem to fail due to `build.zig` not being found in some of their zig deps. I think that's because of the extra logic in their `build.zig.zon.nix` files. Not sure whether they fail because of this PR. Still, I will take a closer look.
