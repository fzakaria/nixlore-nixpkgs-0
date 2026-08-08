From: "corps-fini" <corps-fini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vim-classic: init at 8.3.0
Date: Sat, 08 Aug 2026 20:13:06 +0000
Message-ID: <530282.c5227922604@nixpkgs.nixlore.dev>
In-Reply-To: <530282@nixpkgs.nixlore.dev>
References: <530282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530282#issuecomment-5227922604
X-GitHub-Login: corps-fini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for updating the branch, I've been away.

Regarding vimrc I took inspiration from the vim9 build from nixpkgs and builds from other distros like Gentoo and Arch, so I expect vim users to look for the same experience.
Aren't explicit dependencies necessary? Vim compilation requirtes `hostname`, `libtool`, `pkg-config`, `perl` and the tui backend `ncurses`.
I believe the revert may break cross compilation: https://git.sr.ht/~sircmpwn/vim-classic/tree/v8.3.0/item/src/INSTALLx.txt#L64.
Not sure about the man thing.
I'm fine to move forward with this minimal package, I'm already working on the gui package.
