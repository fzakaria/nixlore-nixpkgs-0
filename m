From: "rc-zb" <rc-zb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newlisp: change upstream to Debian
Date: Tue, 28 Apr 2026 07:31:58 +0000
Message-ID: <514276.c4333218133@nixpkgs.nixlore.dev>
In-Reply-To: <514276@nixpkgs.nixlore.dev>
References: <514276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514276#issuecomment-4333218133
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The original upstream [www.newlisp.org](http://www.newlisp.org) [does not resolve](https://radar.cloudflare.com/scan/61ab7bae-c727-4d50-96a0-702b35552f73/summary). So I have to change it to the [source archive by Debian](https://packages.debian.org/trixie/source/newlisp).
> 
> Is there a precedent of using debian package mirrors as an upstream source in nixpkgs?
> 
> Wikipedia does list a github mirror for newlisp, but with a dead homepage, dead forum and >6 years without any upstream release it might be good to drop unless in active use?

I've been considering dropping it for a long time. Actually I added it simply because [all the mainstream repositories did](https://repology.org/project/newlisp/packages). Sadly Nixpkgs does not collect download metrics, so it should not be dropped unless there is a strong motivation.

By the way, it shouldn't have been too long since the website died, since [Fedora](https://src.fedoraproject.org/rpms/newlisp/blob/rawhide/f/newlisp.spec), [FreeBSD](https://github.com/freebsd/freebsd-ports/blob/97139ae3ab8693d34776ff97fb685bdd51c2c31c/lang/newlisp/Makefile), [Homebrew](https://github.com/Homebrew/homebrew-core/blob/d569f4936238617bed476a31a1021956a5e4b324/Formula/n/newlisp.rb), [Void](https://github.com/void-linux/void-packages/blob/17aa7d68f1dcf7e01afc121633c8db788d913caa/srcpkgs/newlisp/template) all have not coped with the problem. Maybe we should mark it deprecated for now, and wait for a tacit agreement?
