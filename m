From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: Panics because of a bad touchpad
Date: Mon, 21 Jul 2025 15:24:53 +0000
Message-ID: <427013.c3097235914@nixpkgs.nixlore.dev>
In-Reply-To: <427013@nixpkgs.nixlore.dev>
References: <427013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427013#issuecomment-3097235914
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://groups.google.com/g/linux.debian.kernel/c/bMwKiIhGWc0/m/QRWACEjqBAAJ

Does it still happen if you set `boot.kernelParams = [ "i8042.nomux=1" ];`?
