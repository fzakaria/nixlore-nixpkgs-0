From: "httpdev" <httpdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: preload: Not doing anything?
Date: Sat, 29 Nov 2025 14:48:45 +0000
Message-ID: <465407.c3591727927@nixpkgs.nixlore.dev>
In-Reply-To: <465407@nixpkgs.nixlore.dev>
References: <465407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465407#issuecomment-3591727927
X-GitHub-Login: httpdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure dropping it is the way to go, as it breaks configs for people who have enabled it. It might be an old package, but it is widely recommended in tutorials about speeding up Linux application load times:

[1](https://www.fosslinux.com/135006/how-to-use-preload-to-speedup-app-launches-in-ubuntu.htm) [2](https://www.cyberciti.biz/tips/speed-up-your-linux-system.html) [3](https://www.linux.com/training-tutorials/using-preload-speed-linux/) [4](https://gist.github.com/kRHYME7/84ef0f69872eb9b92deb2a0aa4b869bf) [5](https://wiki.archlinux.org/title/Preload).

@LDpro I am still wondering how much this actually speeds up things, especially on an SSD system. Did you get any experience with that?

As far as I can tell, the (a?) successor is [Preload-RS](https://github.com/arunanshub/preload-rs).
