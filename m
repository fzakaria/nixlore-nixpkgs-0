From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: immich
Date: Thu, 14 Aug 2025 17:18:55 +0000
Message-ID: <433721.c3189256706@nixpkgs.nixlore.dev>
In-Reply-To: <433721@nixpkgs.nixlore.dev>
References: <433721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433721#issuecomment-3189256706
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, can reproduce this. Pinging maintainers: @dotlambda, @jvanbruegge, @Scrumplex, @titaniumtown

If I'm searching Hydra correctly, there hasn't been a successful build there yet since Immich was bumped to 1.137.3 in https://github.com/NixOS/nixpkgs/pull/430306 by @Scrumplex. https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.immich.x86_64-linux/all
