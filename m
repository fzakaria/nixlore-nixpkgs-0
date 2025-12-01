From: "jakobkukla" <jakobkukla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnumake: doesn't install `gmake` symlink
Date: Mon, 01 Dec 2025 10:04:40 +0000
Message-ID: <466390.c3595669538@nixpkgs.nixlore.dev>
In-Reply-To: <466390@nixpkgs.nixlore.dev>
References: <466390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466390#issuecomment-3595669538
X-GitHub-Login: jakobkukla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the clarification, if I had seen they didn't even contribute here, I wouldn't have closed the issue yet. I think I will reopen it for now.

I ran into this issue on Ubuntu (not sure if any other major distro does this), which symlinks `make` to `/usr/bin/gmake`. In conjunction with CMake preferring `gmake` over `make` this can lead to quite unexpected behaviour. In my case I got a build error because of a `make` version mismatch. Not sure what the best way forward is here. But since a devshell (even if impure) with cmake is a very basic use-case, I think one would expect it to just work.
