From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] practrand: init at 0.96
Date: Tue, 21 Jul 2026 23:55:37 +0000
Message-ID: <544318.r4749884108@nixpkgs.nixlore.dev>
In-Reply-To: <544318@nixpkgs.nixlore.dev>
References: <544318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544318#pullrequestreview-4749884108
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for making your first contribution to Nixpkgs!  One small thing is that the final executables are named in a pretty generic way.  It might not be a bad idea to prefix them with `PractRand-` to avoid any confusion (`pkgs.topcom` does something similar).  For example, `pkgs.rng-tools` provides a program called `rngtest`, which isn't the same as the one here, but is close enough that it might cause a mixup.  That's kind of a nitpick, though.
