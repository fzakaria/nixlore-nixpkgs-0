From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/frigate: check config before starting service
Date: Fri, 01 Aug 2025 00:21:06 +0000
Message-ID: <429985.c3141721561@nixpkgs.nixlore.dev>
In-Reply-To: <429985@nixpkgs.nixlore.dev>
References: <429985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429985#issuecomment-3141721561
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wondering if we eventually need to provide an opt-out for this, since frigate might probe for hardware devices that are not available in the build sandbox.

And what about cross-compilation? Should we use `cfg.package` (correct for runtime) or `pkgs.buildPackages.frigate` (correct for build time)? And do we (generally) accept pulling in buildtime dependencies like that for cross-compilation?
