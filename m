From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs30-small: init at 30.2
Date: Thu, 13 Nov 2025 13:54:42 +0000
Message-ID: <460970.c3527935073@nixpkgs.nixlore.dev>
In-Reply-To: <460970@nixpkgs.nixlore.dev>
References: <460970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460970#issuecomment-3527935073
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It remembers me an old PR asking to a flavor of emacs with native compilation disabled. My argument was/is "you can keep this locally". I see no need to keep a stripped down software in the Hydra cache.

Further, a truly small Emacs requires "patching" Emacs itself, especially by deleting many if not all Emacs Lisp packages bundled with it - from cedet and use-package to org and eglot.
