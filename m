From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib.getExe' in the Python module tree fails due to infinite recursion (involving isDerivation)
Date: Sat, 27 Jun 2026 22:12:33 +0000
Message-ID: <535642.c4822312168@nixpkgs.nixlore.dev>
In-Reply-To: <535642@nixpkgs.nixlore.dev>
References: <535642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535642#issuecomment-4822312168
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Ah, yes of course- I looked at it very long but somehow completely missed that simply removing the `python.pkgs` from `argcomplete = lib.getExe' python.pkgs.argcomplete "register-python-argcomplete";` is not a good idea here - well, this is a little embarrassing 😅
