From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3: splices do not compose correctly
Date: Wed, 25 Feb 2026 18:52:45 +0000
Message-ID: <476822.c3961311461@nixpkgs.nixlore.dev>
In-Reply-To: <476822@nixpkgs.nixlore.dev>
References: <476822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476822#issuecomment-3961311461
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, this is supposed to be exactly this issue. However I get the correct (same as `python3Packages.bcrypt`) `pkgsCross.x86_64-freebsd.buildPackages.python3Packages.bcrypt` on current nixos-unstable.
