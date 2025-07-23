From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsi686Linux: only throw with aliases enabled
Date: Wed, 23 Jul 2025 14:16:41 +0000
Message-ID: <427243.c3108855875@nixpkgs.nixlore.dev>
In-Reply-To: <427243@nixpkgs.nixlore.dev>
References: <427243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427243#issuecomment-3108855875
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * touches something that should eventually go away and become a variant anyway

This is impossible, because the only reason we build anything for `i686-linux` is because things like Steam and Wine pull in e.g. Mesa from `pkgsi686Linux`, which is critical for support for graphics acceleration for 32‐bit binaries. However in the future this will hopefully happen via cross or multilib instead. (Or we figure out some way to have 32‐bit games talk to 64‐bit Mesa without building 32‐bit Mesa, which would be cool but hard.)
