From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {lixPackageSets.*.,}npb: init at 0-unstable-2026-07-27
Date: Wed, 29 Jul 2026 14:55:57 +0000
Message-ID: <546792.c5119507185@nixpkgs.nixlore.dev>
In-Reply-To: <546792@nixpkgs.nixlore.dev>
References: <546792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546792#issuecomment-5119507185
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Split into wrapped and unwrapped to prevent a full rust rebuild for any of the lix variants

Still need to follow up on the other things but I just remembered I did also want to comment on this: I get why we'd want to do this, but I'm also a bit sad because nix-community/nix-index#317 would mean that people wouldn't be able to properly run `npb` using [comma](https://github.com/nix-community/comma). Not sure what to do about this though, since I don't get the feeling nix-community/nix-index#318 is going to be merged anytime soon.
