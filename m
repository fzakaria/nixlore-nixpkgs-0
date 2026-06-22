From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Symlinked elements.ini to prevent crash when VESTA binary is called
Date: Mon, 22 Jun 2026 11:12:31 +0000
Message-ID: <534201.c4767657049@nixpkgs.nixlore.dev>
In-Reply-To: <534201@nixpkgs.nixlore.dev>
References: <534201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534201#issuecomment-4767657049
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still cannot reproduce the crash. I tried the following: use `nix profile install` and then run `VESTA`; use `nix-shell` and then run `VESTA`; and use `nix-build` and then run `result/bin/VESTA`.

I tried running `strace VESTA 2>&1 | grep elements.ini` to see where it is looking for the file, but the output is empty.

Could you compare `env` for the good and bad cases? Maybe there is some environment variables that make the difference.
