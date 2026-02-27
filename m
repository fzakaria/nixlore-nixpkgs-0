From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: erofs-utils: invalid argument error when mounting erofs image
Date: Fri, 27 Feb 2026 16:03:18 +0000
Message-ID: <494653.c3973737413@nixpkgs.nixlore.dev>
In-Reply-To: <494653@nixpkgs.nixlore.dev>
References: <494653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494653#issuecomment-3973737413
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah it would be great to know what kernel you're running (maybe dropping the output of `zgrep EROFS /proc/config.gz`), I'm not able to reproduce on nixos-unstable with the nixos stock 6.18 kernel.
