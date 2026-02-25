From: "Gawdl3y" <Gawdl3y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libsForQt5.kcmutils
Date: Wed, 25 Feb 2026 20:57:39 +0000
Message-ID: <493836.c3962029134@nixpkgs.nixlore.dev>
In-Reply-To: <493836@nixpkgs.nixlore.dev>
References: <493836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493836#issuecomment-3962029134
X-GitHub-Login: Gawdl3y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this as well. In my case, okteta was the only package that has kcmutils as a dependency. I've removed okteta from my config as a workaround.
