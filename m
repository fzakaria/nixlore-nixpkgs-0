From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Migrate from fuse (2.x) to fuse3 (3.x)
Date: Fri, 05 Jun 2026 12:09:26 +0000
Message-ID: <526161.c4631411773@nixpkgs.nixlore.dev>
In-Reply-To: <526161@nixpkgs.nixlore.dev>
References: <526161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526161#issuecomment-4631411773
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If your thing requires `/etc/fuse.conf` configuration or `fusermount{,3}` executables, then I'd urge you to participate in https://github.com/NixOS/nixpkgs/pull/528369 where `programs.fuse.enable` becomes an opt-in toggle.
