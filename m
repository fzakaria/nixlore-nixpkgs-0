From: "maxammann" <maxammann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ariang
Date: Mon, 22 Jun 2026 09:31:35 +0000
Message-ID: <523144.c4766865263@nixpkgs.nixlore.dev>
In-Reply-To: <523144@nixpkgs.nixlore.dev>
References: <523144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523144#issuecomment-4766865263
X-GitHub-Login: maxammann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Imo `nodejs = nodejs_22;` is the correct fix. That's the latest supported version by the upstream.

If that gets removed from nixpkgs, then this package should be removed aswell and a fork/binary release should be added.

That might suck, but imo its the right thing to do. If the upstream project is longer not compatible with NixOS it should be removed and alternative packages be created.
