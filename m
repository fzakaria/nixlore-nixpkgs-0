From: "MaartenBehn" <MaartenBehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wanderer: init at 0.21.0, nixos/wanderer: init
Date: Thu, 15 Oct 2026 22:12:00 +0000
Message-ID: <445238.c6203343201@nixpkgs.nixlore.dev>
In-Reply-To: <445238@nixpkgs.nixlore.dev>
References: <445238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445238#issuecomment-6203343201
X-GitHub-Login: MaartenBehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @MaartenBehn, mind if I add you as co-maintainer and co-committer? I'd also copy over parts of your PR, esp. the docs and tests, as well as some parts of the module.

sure I am glade I could help!

I am running it with [this config](https://github.com/MaartenBehn/nixos/blob/main/modules/server/wanderer.nix). It all looks good. 

I was a bit confused by the pocketbase service being called wanderer-db but the db package just being called wanderer. 

Maybe we should add section in the docs about PUBLIC_POCKETBASE_URL for initial admin user creation.

Otherwise the PR looks great
