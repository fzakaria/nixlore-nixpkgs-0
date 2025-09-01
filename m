From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: passwdqc: man pages not installed
Date: Mon, 01 Sep 2025 01:47:16 +0000
Message-ID: <439012.c3240637598@nixpkgs.nixlore.dev>
In-Reply-To: <439012@nixpkgs.nixlore.dev>
References: <439012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439012#issuecomment-3240637598
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like this derivation produces it's `man` output incorrectly. They should go into `$man/share/man`, but they are being placed in `$man/man`. Should be a simple `postInstall` to move them.
