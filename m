From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sshfs: `openssh` input should be overridable
Date: Fri, 12 Sep 2025 18:40:17 +0000
Message-ID: <442332.c3286445794@nixpkgs.nixlore.dev>
In-Reply-To: <442332@nixpkgs.nixlore.dev>
References: <442332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442332#issuecomment-3286445794
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Up to your preference to leave it open or to close.

My position is that I posted a usable workaround for your issue, reducing the severity of the problem for anyone with a burning need, but that's not a full fix (and I am kind of surprised myself that plain `override` doesn't work! I just don't let this surprise to stop me).

I am not likely to pick maintainership of sshfs myself, though; and as both FUSE and OpenSSH are pretty good with compatibility, the package can survive lack of maintainers just fine for a long time…
