From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: fix build on aarch64-linux (missing sse2neon dep)
Date: Fri, 17 Apr 2026 18:08:27 +0000
Message-ID: <510887.r4131048588@nixpkgs.nixlore.dev>
In-Reply-To: <510887@nixpkgs.nixlore.dev>
References: <510887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510887#pullrequestreview-4131048588
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> this compiles and seems to run fine on my machine

Successfully tested this PR in https://github.com/nix-community/stylix/pull/2278 with successful [aarch64-linux](https://buildbot.nix-community.org/#/builders/412/builds/3) and [x86_64-linux](https://buildbot.nix-community.org/#/builders/507/builds/13) builds.

> none of these changes should break blender on darwin, I'd love for someone to build it there too though

AFAICT, Stylix does not test Blender on either aarch64-darwin or x86_64-darwin, although [x86_64-darwin seems to reach its EOL in Nixpkgs](https://nixos.org/manual/nixpkgs/unstable/release-notes#x86_64-darwin-26.05). I suppose testing the aarch64-darwin and x86_64-darwin architectures could be done with the [Nix Community builders](https://nix-community.org/community-builders), although I never requested permission there.

This PR LGTM.

Reviewed-by: trueNAHO <trueNAHO@users.noreply.github.com>
