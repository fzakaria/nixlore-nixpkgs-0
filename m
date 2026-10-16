From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wanderer: init at 0.21.0, nixos/wanderer: init
Date: Fri, 16 Oct 2026 06:00:39 +0000
Message-ID: <445238.c6209164391@nixpkgs.nixlore.dev>
In-Reply-To: <445238@nixpkgs.nixlore.dev>
References: <445238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445238#issuecomment-6209164391
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @MaartenBehn, mind if I add you as co-maintainer and co-committer? I'd also copy over parts of your PR, esp. the docs and tests, as well as some parts of the module.
>
> sure I am glade I could help!

🎉

> I am running it with [this config](https://github.com/MaartenBehn/nixos/blob/main/modules/server/wanderer.nix). It all looks good.

Great! I have essentially the same config, also no problems.

> I was a bit confused by the pocketbase service being called wanderer-db but the db package just being called wanderer.

Good catch, renamed the service to `wanderer` to match.

> Maybe we should add section in the docs about PUBLIC_POCKETBASE_URL for initial admin user creation.

I opted for instructing readers to `ssh -L 8090:127.0.0.1:8090 <YOUR-HOST>`-forward the port instead, since it doesn't require a rebuild before/after. PTAL if that's fine with you.
