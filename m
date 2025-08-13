From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.s390x.hello
Date: Wed, 13 Aug 2025 15:29:03 +0000
Message-ID: <428260.c3184397013@nixpkgs.nixlore.dev>
In-Reply-To: <428260@nixpkgs.nixlore.dev>
References: <428260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428260#issuecomment-3184397013
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah oops i forgot to look at rust side of this, but that shouldn't really be an issue unless someone is specifically writing more inline asm using `%r11` right?

I confirm that `pkgsCross.s390x.bonk` builds and runs fine. I think it should be fine to close.
