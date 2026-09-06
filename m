From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fmd-server: init module
Date: Sun, 06 Sep 2026 15:25:52 +0000
Message-ID: <553969.c5560222407@nixpkgs.nixlore.dev>
In-Reply-To: <553969@nixpkgs.nixlore.dev>
References: <553969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553969#issuecomment-5560222407
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would you mind adding a test as well? Just checking that the service turns on and is listening on the given port.

Done

> Also, I noticed that the example config has `WebDir` pointing to `/usr/share/fmd-server/web/` by default. Do we need to handle that in this module?

We don't, since the frontend assets are bundled inside the `fmd-server` package already.
