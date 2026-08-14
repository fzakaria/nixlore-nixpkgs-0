From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/gnome-keyring: keyring sometimes fails to unlock after login
Date: Fri, 14 Aug 2026 12:27:41 +0000
Message-ID: <504370.c5293278216@nixpkgs.nixlore.dev>
In-Reply-To: <504370@nixpkgs.nixlore.dev>
References: <504370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504370#issuecomment-5293278216
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So a friend of mine got possessed by a supernatural being and had an epiphany – apparently the keyring can be unlocked by the LUKS password, so I was wondering, whether you're using disk encryption, too. It seems as if the user pass was replaced by the LUKS pass when unlocking keyring... don't know how that happened or how my friend figured it out but here it is, works for me, too.
