From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: immich: plugin wasmPath persists a Nix store path in the DB, breaking immich-core after upgrade
Date: Tue, 16 Jun 2026 03:49:29 +0000
Message-ID: <524881.c4714706449@nixpkgs.nixlore.dev>
In-Reply-To: <524881@nixpkgs.nixlore.dev>
References: <524881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/524881#issuecomment-4714706449
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume we eventually want to be able to specify plugins declaratively. I'm actually not sure how you currently "install" an Immich plugin, do you just upload it through the web interface?
Anyway, I assume we should still delete all plugins whenever Immich starts and then only those that are "installed" declaratively are added back.
